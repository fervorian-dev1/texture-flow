using System.Globalization;
using System.Runtime.CompilerServices;
using System.Windows;
using System.Windows.Automation;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Threading;
namespace TextureFlow;

// Add number editors without replacing any existing slider, range, event or saved setting.
public static class SliderNumbers {
 static readonly ConditionalWeakTable<Slider,Editor> editors=new();
 static readonly ConditionalWeakTable<MainWindow,object> watched=new();
 [ModuleInitializer] public static void Register()=>EventManager.RegisterClassHandler(typeof(MainWindow),FrameworkElement.LoadedEvent,new RoutedEventHandler(Loaded));
 static void Loaded(object sender,RoutedEventArgs e){if(sender is not MainWindow main||!ReferenceEquals(e.OriginalSource,main)||watched.TryGetValue(main,out _))return;watched.Add(main,new object());
  var pending=new DispatcherTimer(DispatcherPriority.Background,main.Dispatcher){Interval=TimeSpan.FromMilliseconds(100)};
  pending.Tick+=(_,_)=>{pending.Stop();if(main.IsLoaded)Scan(main);};
  main.LayoutUpdated+=(_,_)=>{if(main.IsVisible&&!pending.IsEnabled)pending.Start();};main.Closed+=(_,_)=>pending.Stop();
  main.Dispatcher.BeginInvoke(DispatcherPriority.ContextIdle,new Action(()=>{if(main.IsLoaded)Scan(main);}));
 }
 static void Scan(DependencyObject root){var found=new List<Slider>();void Visit(DependencyObject node){foreach(var item in LogicalTreeHelper.GetChildren(node))if(item is DependencyObject child){if(child is Slider slider)found.Add(slider);else Visit(child);}}Visit(root);foreach(var slider in found)Attach(slider);}
 public static TextBox? Attach(Slider slider){if(editors.TryGetValue(slider,out var existing))return existing.Input;if(slider.Parent is not Panel panel)return null;int index=panel.Children.IndexOf(slider);if(index<0)return null;
  var row=new Grid{HorizontalAlignment=slider.HorizontalAlignment,VerticalAlignment=slider.VerticalAlignment};row.ColumnDefinitions.Add(new ColumnDefinition{Width=new GridLength(1,GridUnitType.Star)});row.ColumnDefinitions.Add(new ColumnDefinition{Width=GridLength.Auto});
  Grid.SetRow(row,Grid.GetRow(slider));Grid.SetColumn(row,Grid.GetColumn(slider));Grid.SetRowSpan(row,Grid.GetRowSpan(slider));Grid.SetColumnSpan(row,Grid.GetColumnSpan(slider));DockPanel.SetDock(row,DockPanel.GetDock(slider));Panel.SetZIndex(row,Panel.GetZIndex(slider));
  row.SetBinding(UIElement.VisibilityProperty,new Binding(nameof(slider.Visibility)){Source=slider});
  var input=new TextBox{Width=112,MinHeight=26,Margin=new Thickness(8,2,2,2),Padding=new Thickness(5,3,5,3),VerticalContentAlignment=VerticalAlignment.Center,VerticalAlignment=VerticalAlignment.Center,Foreground=Brushes.Black,Background=Brushes.White,BorderBrush=Brushes.Gray,BorderThickness=new Thickness(1),TextAlignment=TextAlignment.Right};Grid.SetColumn(input,1);input.SetBinding(UIElement.IsEnabledProperty,new Binding(nameof(slider.IsEnabled)){Source=slider});
  string name=string.IsNullOrEmpty(slider.Name)?"Slider":slider.Name;AutomationProperties.SetName(input,name+" exact value");AutomationProperties.SetHelpText(input,"Type a value and press Enter or click another control. Escape cancels your edit.");
  var editor=new Editor(slider,input);editors.Add(slider,editor);panel.Children.RemoveAt(index);panel.Children.Insert(index,row);row.Children.Add(slider);row.Children.Add(input);return input;
 }
 public static bool TryValue(Slider slider,string text,CultureInfo culture,out double value){const NumberStyles style=NumberStyles.Float;bool parsed=double.TryParse(text,style,culture,out value)||double.TryParse(text,style,CultureInfo.InvariantCulture,out value);if(!parsed||!double.IsFinite(value)||value<slider.Minimum||value>slider.Maximum)return false;if(slider.IsSnapToTickEnabled){if(slider.Ticks.Count>0){double candidate=value;return slider.Ticks.Any(t=>Math.Abs(t-candidate)<1e-9);}double step=slider.TickFrequency;if(step>0&&Math.Abs((value-slider.Minimum)/step-Math.Round((value-slider.Minimum)/step))>1e-9)return false;}return true;}
 public static bool Commit(Slider slider,TextBox input,bool restoreInvalid=false){if(!editors.TryGetValue(slider,out var editor)||!ReferenceEquals(input,editor.Input))return false;return editor.Commit(restoreInvalid);}
 sealed class Editor {
  readonly Slider slider;readonly Brush border;readonly Thickness borderThickness;public TextBox Input{get;}
  public Editor(Slider slider,TextBox input){this.slider=slider;Input=input;border=input.BorderBrush;borderThickness=input.BorderThickness;Refresh();slider.ValueChanged+=(_,_)=>Refresh();Input.PreviewKeyDown+=Key;Input.LostKeyboardFocus+=(_,_)=>Commit(true);Input.GotKeyboardFocus+=(_,_)=>Input.Dispatcher.BeginInvoke(new Action(()=>{if(Input.IsKeyboardFocusWithin)Input.SelectAll();}));}
  string Range=>"Type "+slider.Minimum.ToString("G",CultureInfo.CurrentCulture)+" to "+slider.Maximum.ToString("G",CultureInfo.CurrentCulture)+(slider.IsSnapToTickEnabled?" (tick values only)":"")+". Enter or click away to apply; Escape cancels.";
  void Refresh(){double value=slider.Value;Input.Text=(double)(float)value==value?((float)value).ToString("G",CultureInfo.CurrentCulture):value.ToString("G",CultureInfo.CurrentCulture);Clear();}
  void Clear(){Input.BorderBrush=border;Input.BorderThickness=borderThickness;Input.ToolTip=Range;AutomationProperties.SetHelpText(Input,Range);}
  public bool Commit(bool restoreInvalid){if(TryValue(slider,Input.Text,CultureInfo.CurrentCulture,out double value)){slider.SetCurrentValue(System.Windows.Controls.Primitives.RangeBase.ValueProperty,value);Refresh();return true;}if(restoreInvalid)Refresh();else{Input.BorderBrush=Brushes.Firebrick;Input.BorderThickness=new Thickness(2);Input.ToolTip="That value was not applied. "+Range;AutomationProperties.SetHelpText(Input,(string)Input.ToolTip);}return false;}
  void Key(object sender,KeyEventArgs e){if(e.Key==System.Windows.Input.Key.Enter){Commit(false);e.Handled=true;}else if(e.Key==System.Windows.Input.Key.Escape){Refresh();e.Handled=true;}}
 }
}

using System.Runtime.CompilerServices;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Threading;
using System.Windows.Interop;
namespace TextureFlow;
public static class GifBootstrap {
 static readonly ConditionalWeakTable<MainWindow,object> attached=new();
 [ModuleInitializer] public static void Register()=>EventManager.RegisterClassHandler(typeof(MainWindow),FrameworkElement.LoadedEvent,new RoutedEventHandler(Loaded));
 static void Loaded(object sender,RoutedEventArgs e){if(Environment.GetEnvironmentVariable("TEXTUREFLOW_DISABLE_GIF")=="1")return;if(sender is not MainWindow main||!ReferenceEquals(e.OriginalSource,main)||(bool)main.GetValue(SkyboxVoidBootstrap.SuppressProperty)||attached.TryGetValue(main,out _))return;attached.Add(main,new object());main.Dispatcher.BeginInvoke(DispatcherPriority.Loaded,new Action(main.AttachGifTab));}
}
public partial class MainWindow {
 public void AttachGifTab(){if(Content is not TabControl tabs||tabs.Items.Cast<TabItem>().Any(t=>t.Header?.ToString()=="GIF stickers"))return;var item=new TabItem{Header="GIF stickers",Foreground=System.Windows.Media.Brushes.Black};tabs.Items.Add(item);GifTab? control=null;TabItem? prior=tabs.SelectedItem as TabItem;bool reverting=false;
 tabs.SelectionChanged+=(_,e)=>{if(reverting||!ReferenceEquals(e.Source,tabs))return;if(control?.IsWorking==true){reverting=true;tabs.SelectedItem=prior;reverting=false;timer.Stop();return;}if(tabs.SelectedItem==item){timer.Stop();control??=new GifTab(this);item.Content=control;control.SetActive(true);}else control?.SetActive(false);prior=tabs.SelectedItem as TabItem;};var source=HwndSource.FromHwnd(new WindowInteropHelper(this).Handle);HwndSourceHook hook=(IntPtr hwnd,int msg,IntPtr w,IntPtr l,ref bool handled)=>{if(control?.IsWorking==true&&(msg==0x0010||(msg==0x0112&&(w.ToInt64()&0xFFF0)==0xF060))){handled=true;return IntPtr.Zero;}return IntPtr.Zero;};source?.AddHook(hook);Closed+=(_,_)=>source?.RemoveHook(hook);
 Closing+=(_,e)=>{if(e.Cancel)return;if(control?.IsWorking==true){e.Cancel=true;MessageBox.Show(this,"Please wait for your GIF operation to finish.","Texture Flow");return;}control?.Dispose();};
 }
}

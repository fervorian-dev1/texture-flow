using System.Windows;
using System.Windows.Controls;
namespace TextureFlow;
public partial class MainWindow {
 public static MainWindow NewGifTools(MainWindow owner){var editor=NewVoidTools(owner);editor.Title="Paint where your GIF goes - Texture Flow";((TabItem)editor.Steps.Items[1]).Header="Paint the GIF spot";foreach(var button in Descendants<Button>(editor.Content as DependencyObject)){string text=button.Content?.ToString()??"";if(text=="Done - see my sky / void")button.Content="Done - see my GIF";if(text.Contains("moving image",StringComparison.OrdinalIgnoreCase)||text.Contains("moving texture",StringComparison.OrdinalIgnoreCase))button.Visibility=Visibility.Collapsed;}foreach(var block in Descendants<TextBlock>(editor.Content as DependencyObject))if(block.Text.StartsWith("1. Click a color to fill it."))block.Text="Fill a color, then use Paint add / Paint erase to tidy the spot. Done returns to your GIF.";return editor;}
 public void GifUseFirstFrame(GifClip clip){Check();SetMovingTexture(clip.Frames[0],clip.Name);SaveActiveEffect();}
 public void GifPaintSpot(){VoidPaintOpening();}
 public void GifSetExample(){VoidExample();activeEffect!.Name="My GIF spot";GifUseFirstFrame(GifClip.Example());}
}

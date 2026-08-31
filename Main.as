package
{
   import flash.display.Sprite;
   import flash.display.StageScaleMode;
   import flash.display.StageAlign;
   import flash.events.Event;
   import disney.core.MainClient;
   
   [SWF(width="800", height="600", backgroundColor="#1a1a1a", frameRate="60")]
   public class Main extends Sprite
   {
      public function Main()
      {
         if (stage)
         {
            init();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE, init);
         }
      }
      
      private function init(e:Event = null):void
      {
         removeEventListener(Event.ADDED_TO_STAGE, init);
         stage.scaleMode = StageScaleMode.NO_SCALE;
         stage.align = StageAlign.TOP_LEFT;
         
         // Iniciar Loader Principal
         var loaderInstance:MainClient = new disney.core.MainClient();
         addChild(loaderInstance);
      }
   }
}

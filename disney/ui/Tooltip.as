package disney.ui
{
   import disney.gfx.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.utils.*;
   
   public class Tooltip extends PanelBox
   {
      public static var instance:Tooltip;
      
      private var charlie185:LabelField;
      public var echo187:Sprite;
      
      public function Tooltip(targetIcon:DisplayObjectContainer = null, hostContainer:* = null, tooltipText:String = "Write the content of the bubble.", textColor:int = 0, bgColor:int = 0, borderColor:int = 0, borderWidth:Number = 0.5)
      {
         this.echo187 = new Sprite();
         var pContainer:DisplayObjectContainer = null;
         if (hostContainer is DisplayObjectContainer)
         {
            pContainer = hostContainer as DisplayObjectContainer;
         }
         else if (targetIcon && targetIcon.parent)
         {
            pContainer = targetIcon.parent;
         }
         super(pContainer);
         
         this.charlie185 = new LabelField(this.echo187, 5, 2, tooltipText, -1, textColor);
         this.Config_tt(10, 4, true, true, bgColor, borderColor, borderWidth, false);
         this.mouseEnabled = false;
         this.mouseChildren = false;
         addChild(this.echo187);
         
         if (targetIcon)
         {
            this.setup_events(targetIcon, hostContainer);
         }
      }
      
      private function Config_tt(param1:int, param2:int, param3:Boolean, param4:Boolean, param5:int, param6:int, param7:Number, param8:Boolean) : void
      {
         super.width = this.charlie185.width + param1;
         super.height = this.echo187.height + param2;
         super.afficherFond = param3;
         super.bordureRondeUniquementBas = param4;
         super.couleurFond = param5;
         super.couleurBordure = param6;
         super.grosseurBordure = param7;
         super.visible = param8;
      }
      
      private function setup_events(targetIcon:DisplayObjectContainer, hostContainer:*) : void
      {
         var selfRef:Tooltip = this;
         
         var showTooltip:Function = function(e:MouseEvent = null):void
         {
            instance = selfRef;
            if (!selfRef.parent && hostContainer is DisplayObjectContainer)
            {
               (hostContainer as DisplayObjectContainer).addChild(selfRef);
            }
            if (selfRef.parent)
            {
               try
               {
                  selfRef.parent.setChildIndex(selfRef, selfRef.parent.numChildren - 1);
               }
               catch(eIdx:Error) {}
               
               try
               {
                  var iconGlobal:Point = targetIcon.localToGlobal(new Point(targetIcon.width + 6, (targetIcon.height - selfRef.height) / 2));
                  var localPos:Point = selfRef.parent.globalToLocal(iconGlobal);
                  
                  selfRef.x = Math.round(localPos.x);
                  selfRef.y = Math.round(localPos.y);
                  
                  if (targetIcon.stage && (iconGlobal.x + selfRef.width > targetIcon.stage.stageWidth - 10))
                  {
                     var iconLeftGlobal:Point = targetIcon.localToGlobal(new Point(-selfRef.width - 6, (targetIcon.height - selfRef.height) / 2));
                     var leftLocalPos:Point = selfRef.parent.globalToLocal(iconLeftGlobal);
                     selfRef.x = Math.round(leftLocalPos.x);
                  }
               }
               catch(ePos:Error)
               {
                  selfRef.x = targetIcon.x + targetIcon.width + 6;
                  selfRef.y = targetIcon.y;
               }
            }
            selfRef.visible = true;
         };
         
         var hideTooltip:Function = function(e:MouseEvent = null):void
         {
            selfRef.visible = false;
         };
         
         targetIcon.addEventListener(MouseEvent.MOUSE_OVER, showTooltip);
         targetIcon.addEventListener(MouseEvent.MOUSE_MOVE, showTooltip);
         targetIcon.addEventListener(MouseEvent.MOUSE_OUT, hideTooltip);
      }
   }
}

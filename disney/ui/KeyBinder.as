package disney.ui
{
   import disney.gfx.*;;
   import flash.display.*;
   import flash.events.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   
   public class KeyBinder extends PanelBox
   {
       
      
      private var charlie185:LabelField;
      
      public var echo187:Sprite;
      
      public var param1:*;
      
      public var key_pressed:*;
      
      public var callback:*;
      
      public var cal2:*;
      
      public var keys_codes:*;
      
      public function KeyBinder(param1:DisplayObjectContainer, param2:*, param3:*, param4:*)
      {
         this.echo187 = new Sprite();
         this.keys_codes = {
            "0":"Unidentified",
            "8":"Backspace",
            "9":"Tab",
            ("12"):"Clear",
            ("13"):"Enter",
            ("16"):"Shift",
            ("17"):"Ctrl",
            ("18"):"Alt",
            ("19"):"Pause/Break",
            ("20"):"CapsLock",
            ("27"):"Escape",
            ("32"):"SpaceBar",
            ("33"):"PageUp",
            ("34"):"PageDown",
            ("35"):"End",
            ("36"):"Home",
            ("37"):"LeftArrow",
            ("38"):"UpArrow",
            ("39"):"RightArrow",
            ("40"):"DownArrow",
            ("41"):"Select",
            ("42"):"Print",
            ("43"):"Execute",
            ("44"):"PrintScreen/Snapshot",
            ("45"):"Insert",
            ("46"):"Delete",
            ("47"):"Help",
            ("48"):"0",
            ("49"):"1",
            ("50"):"2",
            ("51"):"3",
            ("52"):"4",
            ("53"):"5",
            ("54"):"6",
            ("55"):"7",
            ("56"):"8",
            ("57"):"9",
            ("65"):"A",
            ("66"):"B",
            ("67"):"C",
            ("68"):"D",
            ("69"):"E",
            ("70"):"F",
            ("71"):"G",
            ("72"):"H",
            ("73"):"I",
            ("74"):"J",
            ("75"):"K",
            ("76"):"L",
            ("77"):"M",
            ("78"):"N",
            ("79"):"O",
            ("80"):"P",
            ("81"):"Q",
            ("82"):"R",
            ("83"):"S",
            ("84"):"T",
            ("85"):"U",
            ("86"):"V",
            ("87"):"W",
            ("88"):"X",
            ("89"):"Y",
            ("90"):"Z",
            ("91"):"LeftWindow/Meta/OSKey",
            ("92"):"RightWindow/Meta/OSKey",
            ("93"):"ContextMenu",
            ("96"):"Numpad0",
            ("97"):"Numpad1",
            ("98"):"Numpad2",
            ("99"):"Numpad3",
            ("100"):"Numpad4",
            ("101"):"Numpad5",
            ("102"):"Numpad6",
            ("103"):"Numpad7",
            ("104"):"Numpad8",
            ("105"):"Numpad9",
            ("106"):"Multiply",
            ("107"):"Add",
            ("108"):"KeypadEnter",
            ("109"):"Subtract",
            ("110"):"DecimalPoint",
            ("111"):"Divide",
            ("112"):"F1",
            ("113"):"F2",
            ("114"):"F3",
            ("115"):"F4",
            ("116"):"F5",
            ("117"):"F6",
            ("118"):"F7",
            ("119"):"F8",
            ("120"):"F9",
            ("121"):"F10",
            ("122"):"F11",
            ("123"):"F12",
            ("124"):"F13",
            ("125"):"F14",
            ("126"):"F15",
            ("127"):"F16",
            ("128"):"F17",
            ("129"):"F18",
            ("130"):"F19",
            ("131"):"F20",
            ("132"):"F21",
            ("133"):"F22",
            ("134"):"F23",
            ("135"):"F24",
            ("136"):"F25",
            ("137"):"F26",
            ("138"):"F27",
            ("139"):"F28",
            ("140"):"F29",
            ("141"):"F30",
            ("142"):"F31",
            ("143"):"F32",
            ("144"):"NumLock",
            ("145"):"ScrollLock",
            ("166"):"Navigate/PageBack",
            ("167"):"Navigate/PageForward",
            ("168"):"Reload/RefreshPage",
            ("174"):"AudioVolumeDown",
            ("175"):"AudioVolumeUp",
            ("186"):"Semi-colon",
            ("187"):"EqualSign",
            ("188"):"Comma",
            ("189"):"Dash",
            ("190"):"Period",
            ("191"):"ForwardSlash",
            ("192"):"GraveAccent",
            ("219"):"OpenBracket",
            ("220"):"BackSlash",
            ("221"):"CloseBracket",
            ("222"):"SingleQuote"
         };
         super(param2);
         this.charlie185 = new LabelField(this.echo187,5,2,"<font color=\"#CCCCCC\">PRESS A KEY </font><font color=\"#CCCCCC\">[..]</font>",-1,0);
         this.Config_tt(10,4,true,true,0,0,0.5,false);
         this.param1 = param1;
         this.callback = param3;
         this.cal2 = param4;
         addChild(this.echo187);
         param2.setChildIndex(this,param2.numChildren - 1);
         param1.addEventListener(MouseEvent.RIGHT_MOUSE_DOWN,this.gamma189);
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
      
      private function gamma189(param1:MouseEvent) : void
      {
         if(!visible)
         {
            x = this.param1.parent.mouseX + 0;
            y = this.param1.parent.mouseY + 25;
            visible = true;
            this.param1.stage.addEventListener(KeyboardEvent.KEY_DOWN,this.hotel190);
            this.param1.stage.addEventListener(MouseEvent.CLICK,this.india191);
         }
         else
         {
            visible = false;
            this.param1.stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.hotel190);
            this.param1.stage.removeEventListener(MouseEvent.CLICK,this.india191);
            this.callback.apply(this.cal2,[this.key_pressed]);
         }
      }
      
      private function hotel190(param1:KeyboardEvent) : void
      {
         if(this.keys_codes[param1.keyCode] == "Enter")
         {
            return this.india191(null);
         }
         this.key_pressed = this.keys_codes[param1.keyCode];
         if(this.key_pressed == "Backspace")
         {
            this.key_pressed = null;
         }
         if(this.key_pressed)
         {
            this.charlie185.text = "<font color=\"#CCCCCC\">PRESS A KEY </font><font color=\"#c95928\">[" + this.key_pressed + "]</font>";
         }
         else
         {
            this.charlie185.text = "<font color=\"#CCCCCC\">PRESS A KEY </font><font color=\"#CCCCCC\">[..]</font>";
         }
      }
      
      private function india191(param1:MouseEvent) : void
      {
         if(param1.target != this.echo187 || param1 == null)
         {
            visible = false;
            this.param1.stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.hotel190);
            this.param1.stage.removeEventListener(MouseEvent.CLICK,this.india191);
            this.callback.apply(this.cal2,[this.key_pressed]);
         }
      }
   }
}

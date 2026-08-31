package disney.core
{
   import flash.events.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   
   public class InputManager
   {
      public var main_instance:MainClient;
      public var keys_instance:Keys;
      public var pressed_keys:Array;
      public var pressing_up_key:Boolean;
      public var pressing_w_key:Boolean;
      public var active_shortcut_field:Object = null;
      public var keys_codes:Object;
      public var shortcuts:Object;
      
      // Backwards-compatibility aliases
      public function get phoenix68():Array { return this.pressed_keys; }
      public function set phoenix68(val:Array):void { this.pressed_keys = val; }
      public function get quasar69():Boolean { return this.pressing_up_key; }
      public function set quasar69(val:Boolean):void { this.pressing_up_key = val; }
      public function get ranger70():Boolean { return this.pressing_w_key; }
      public function set ranger70(val:Boolean):void { this.pressing_w_key = val; }
      public function get shadow71():Object { return this.active_shortcut_field; }
      public function set shadow71(val:Object):void { this.active_shortcut_field = val; }
      
      public function InputManager()
      {
         this.main_instance = MainClient.instance;
         this.keys_instance = this.main_instance.Keys;
         this.pressed_keys = new Array();
         this.keys_codes = {
            "0": "Unidentified",
            "8": "Backspace",
            "9": "Tab",
            "12": "Clear",
            "13": "Enter",
            "16": "Shift",
            "17": "Ctrl",
            "18": "Alt",
            "19": "Pause/Break",
            "20": "CapsLock",
            "27": "Escape",
            "32": "SpaceBar",
            "33": "PageUp",
            "34": "PageDown",
            "35": "End",
            "36": "Home",
            "37": "LeftArrow",
            "38": "UpArrow",
            "39": "RightArrow",
            "40": "DownArrow",
            "41": "Select",
            "42": "Print",
            "43": "Execute",
            "44": "PrintScreen/Snapshot",
            "45": "Insert",
            "46": "Delete",
            "47": "Help",
            "48": "0", "49": "1", "50": "2", "51": "3", "52": "4",
            "53": "5", "54": "6", "55": "7", "56": "8", "57": "9",
            "65": "A", "66": "B", "67": "C", "68": "D", "69": "E",
            "70": "F", "71": "G", "72": "H", "73": "I", "74": "J",
            "75": "K", "76": "L", "77": "M", "78": "N", "79": "O",
            "80": "P", "81": "Q", "82": "R", "83": "S", "84": "T",
            "85": "U", "86": "V", "87": "W", "88": "X", "89": "Y", "90": "Z",
            "91": "LeftWindow/Meta/OSKey",
            "92": "RightWindow/Meta/OSKey",
            "93": "ContextMenu",
            "96": "Numpad0", "97": "Numpad1", "98": "Numpad2", "99": "Numpad3", "100": "Numpad4",
            "101": "Numpad5", "102": "Numpad6", "103": "Numpad7", "104": "Numpad8", "105": "Numpad9",
            "106": "Multiply",
            "107": "Add",
            "108": "KeypadEnter",
            "109": "Subtract",
            "110": "DecimalPoint",
            "111": "Divide",
            "112": "F1", "113": "F2", "114": "F3", "115": "F4", "116": "F5", "117": "F6",
            "118": "F7", "119": "F8", "120": "F9", "121": "F10", "122": "F11", "123": "F12",
            "124": "F13", "125": "F14", "126": "F15", "127": "F16", "128": "F17", "129": "F18",
            "130": "F19", "131": "F20", "132": "F21", "133": "F22", "134": "F23", "135": "F24",
            "136": "F25", "137": "F26", "138": "F27", "139": "F28", "140": "F29", "141": "F30",
            "142": "F31", "143": "F32",
            "144": "NumLock",
            "145": "ScrollLock",
            "166": "Navigate/PageBack",
            "167": "Navigate/PageForward",
            "168": "Reload/RefreshPage",
            "174": "AudioVolumeDown",
            "175": "AudioVolumeUp",
            "186": "Semi-colon",
            "187": "EqualSign",
            "188": "Comma",
            "189": "Dash",
            "190": "Period",
            "191": "ForwardSlash",
            "192": "GraveAccent",
            "219": "OpenBracket",
            "220": "BackSlash",
            "221": "CloseBracket",
            "222": "SingleQuote"
         };
         this.shortcuts = {};
      }
      
      public function on_key_down(e:KeyboardEvent) : void
      {
         var shortcutObj:Object = null;
         if (!this.main_instance.utopia73)
         {
            return;
         }
         if (e.isDefaultPrevented())
         {
            return;
         }
         if (e.keyLocation == 4)
         {
            return;
         }
          var keyCode:uint = e.keyCode;
          var keyStr:String = String(this.keys_codes[keyCode]);
          if (this.pressed_keys.indexOf(keyStr) < 0)
          {
             this.pressed_keys.push(keyStr);
          }
          var comboStr:String = this.trim(this.pressed_keys.join(" ").toUpperCase());
          var sierraUpper:String = (this.keys_instance && this.keys_instance.sierra45) ? this.keys_instance.sierra45.toUpperCase() : "";
          var isMenuKey:Boolean = (keyCode == Keyboard.INSERT) ||
                                  (keyStr && keyStr.toUpperCase() == "INSERT") ||
                                  (sierraUpper.length > 0 && keyStr && keyStr.toUpperCase() == sierraUpper) ||
                                  (sierraUpper.length > 0 && comboStr && comboStr == sierraUpper);
          
          if (this.main_instance.stage && this.main_instance.stage.focus is TextField && TextField(this.main_instance.stage.focus).type == TextFieldType.INPUT && TextField(this.main_instance.stage.focus).stage != null)
          {
             if (!isMenuKey)
             {
                return;
             }
          }
          if (keyCode == Keyboard.C)
          {
             if (this.main_instance.custom_emote)
             {
                this.main_instance.PacketManager.send_emote(this.main_instance.selected_emote);
             }
          }
          switch(keyCode)
          {
             case Keyboard.UP:
                if (!this.pressing_w_key)
                {
                   this.pressing_up_key = true;
                }
                this.main_instance.moved = true;
                break;
             case Keyboard.Z:
                if (this.main_instance.french_layout)
                {
                   if (!this.pressing_up_key)
                   {
                      this.pressing_w_key = true;
                   }
                   this.main_instance.moved = true;
                }
                break;
             case Keyboard.Q:
                if (this.main_instance.french_layout)
                {
                   this.main_instance.moved = true;
                }
                break;
             case Keyboard.W:
                if (!this.main_instance.french_layout)
                {
                   if (!this.pressing_up_key)
                   {
                      this.pressing_w_key = true;
                   }
                   this.main_instance.moved = true;
                }
                break;
             case Keyboard.A:
                if (!this.main_instance.french_layout)
                {
                   this.main_instance.moved = true;
                }
                break;
             case Keyboard.D:
             case Keyboard.LEFT:
             case Keyboard.RIGHT:
             case Keyboard.S:
             case Keyboard.DOWN:
                this.main_instance.moved = true;
                if (this.main_instance.PacketManager.current_timeout > -1)
                {
                   this.main_instance.PacketManager.disable_auto_play();
                }
                break;
             case Keyboard.ESCAPE:
                if (this.main_instance.Interface)
                {
                   if (this.active_shortcut_field == null)
                   {
                      this.main_instance.Interface.menu.close_menu();
                   }
                }
                break;
             case Keyboard.DELETE:
                if (this.main_instance.vortex74)
                {
                   this.main_instance.wraith75();
                   break;
                }
          }
          if (isMenuKey)
          {
             if (!this.main_instance.Keys || !this.main_instance.Keys.ui_button_class || !this.main_instance.Keys.ui_text_field_class || !this.main_instance.Keys.ui_element_class)
             {
                if (this.main_instance.Keys)
                {
                   this.main_instance.Keys.parse_classes();
                }
                if (!this.main_instance.Keys || !this.main_instance.Keys.ui_button_class || !this.main_instance.Keys.ui_text_field_class || !this.main_instance.Keys.ui_element_class)
                {
                   this.main_instance.debug_log("[UI] Game classes not ready yet. Please wait for game initialization.", "WARN");
                   return;
                }
             }
             if (!this.main_instance.Interface)
             {
                try
                {
                   this.main_instance.Interface = new disney.core.Interface();
                }
                catch(eInt:Error)
                {
                   this.main_instance.debug_log("[UI] Error creating Interface: " + eInt.message, "ERROR");
                   return;
                }
             }
             if (this.main_instance.Interface && this.main_instance.Interface.menu)
             {
                this.main_instance.Interface.menu.toggle_menu();
                this.main_instance.Interface.menu.change_menu_tab(this.main_instance.Interface.menu.current_tab);
             }
             return;
          }
          if (comboStr in this.shortcuts)
         {
            shortcutObj = this.shortcuts[comboStr];
         }
         else if (keyStr.toUpperCase() in this.shortcuts)
         {
            shortcutObj = this.shortcuts[keyStr.toUpperCase()];
         }
         if (shortcutObj)
         {
            if (shortcutObj.name == "general_CRR")
            {
               if (this.main_instance.change_room_ht)
               {
                  this.main_instance.yacht77 = (this.main_instance.yacht77 + 1) % this.main_instance.roomList.length;
                  this.main_instance.execute_command("/room " + this.main_instance.roomList[this.main_instance.yacht77]);
               }
               return;
            }
            shortcutObj.ui[this.keys_instance.check_button_exec](new MouseEvent("mouseDown"));
         }
      }
      public function tiger72(e:KeyboardEvent):void { this.on_key_down(e); }
      
      public function on_key_up(e:KeyboardEvent) : void
      {
         if (!this.main_instance.utopia73)
         {
            return;
         }
         if (e.keyLocation == 4)
         {
            return;
         }
         var keyCode:uint = e.keyCode;
         var keyStr:String = String(this.keys_codes[keyCode]);
         var idx:int = this.pressed_keys.indexOf(keyStr);
         if (idx > -1)
         {
            this.pressed_keys.splice(idx, 1);
         }
         if (keyCode == Keyboard.UP)
         {
            this.pressing_up_key = false;
         }
         else if (keyCode == Keyboard.W && !this.main_instance.french_layout)
         {
            this.pressing_w_key = false;
         }
         else if (keyCode == Keyboard.Z && this.main_instance.french_layout)
         {
            this.pressing_w_key = false;
         }
      }
      public function zenith78(e:KeyboardEvent):void { this.on_key_up(e); }
      
      public function trim(str:String) : String
      {
         if (!str)
         {
            return undefined;
         }
         return str.replace(new RegExp("^\\s*|\\s*$", "gim"), "");
      }
      public function xenon76(str:String):String { return this.trim(str); }
   }
}

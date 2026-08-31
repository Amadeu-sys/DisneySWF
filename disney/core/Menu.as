package disney.core
{
   import disney.ui.*;;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.ui.*;
   import flash.utils.*;
   
   public dynamic class Menu extends MovieClip
   {
      public var tab_button_names:Array;
      public var tab_y_offset:* = 25;
      public var current_tab:String = "general";
      public var keys:*;
      public var keyboard_instance:*;
      public var keys_instance:*;
      public var main_instance:*;
      public var interface_target:*;
      public var settings_button:*;
      public var settings_ui:*;
      public var config_button:*;
      
      public function Menu(target:*, title:String = "Menu", width:int = 430, height:int = 330)
      {
         this.tab_button_names = [];
         this.keys = {};
         this.menu_x = width;
         this.menu_y = height;
         this.main_instance = MainClient.instance;
         this.keys_instance = this.main_instance.Keys;
         this.keyboard_instance = this.main_instance.InputManager;
         this.interface_target = target;
         super();
         
         // Menu base window
         this.menu_ui = new this.keys_instance.ui_element_class(width, height);
         this.menu_ui[this.keys_instance.set_prep_ui](this.keys_instance.prep_ui_class[this.keys_instance.prep_ui1_instance], 30);
         this.menu_ui.x = 200;
         this.menu_ui.y = 105;
         this.menu_ui[this.keys_instance.set_box](title, this.close_menu, 11);
         
         // Sidebar UI
         this.side_ui = new this.keys_instance.ui_element_class(60, height);
         this.side_ui[this.keys_instance.set_prep_ui](this.keys_instance.prep_ui_class[this.keys_instance.prep_ui4_instance], 15);
         this.side_ui[this.keys_instance.set_scrollable](true);
         
         // Content options panel
         this.options_ui = new this.keys_instance.ui_element_class(width - 70, height - 25);
         this.menu_ui[this.keys_instance.add_ui_element](this.side_ui, this.options_ui);
         this.options_ui.x -= 20;
         this.menu_ui[this.keys_instance.set_draggable]();
      }
      
      public function init_default_tab() : void
      {
         this.menu_ui[this.keys_instance.set_shape](62, 0, false, this.menu_y);
      }
      public function foxtrot32() : void { this.init_default_tab(); }
      
      public function set_shape_tab() : void
      {
         this.menu_ui[this.keys_instance.set_shape](0, this.menu_y - 62, true, this.menu_x);
      }
      public function lightning64() : void { this.set_shape_tab(); }
      
      public function add_settings() : void
      {
         try
         {
            if (this.keys_instance && this.keys_instance.ui_sprite2_class)
            {
               this.settings_button = new this.keys_instance.ui_sprite2_class(this.main_instance.host_url + "images/settings.png", 20, 20);
            }
            if (!this.settings_button) this.settings_button = new Sprite();
            
            if (this.keys_instance && this.keys_instance.ui_element_class)
            {
               this.settings_ui = new this.keys_instance.ui_element_class(this.menu_x - 70, this.menu_y - 25);
            }
            if (!this.settings_ui) this.settings_ui = new Sprite();
            
            if (this.keys_instance.set_prep_ui && this.keys_instance.prep_ui_class && this.keys_instance.prep_ui1_instance && this.settings_ui.hasOwnProperty(this.keys_instance.set_prep_ui))
            {
               this.settings_ui[this.keys_instance.set_prep_ui](this.keys_instance.prep_ui_class[this.keys_instance.prep_ui1_instance], 30);
            }
            this.settings_ui.x = 100;
            this.settings_ui.y = 100;
            if (this.keys_instance.set_box && this.settings_ui.hasOwnProperty(this.keys_instance.set_box))
            {
               this.settings_ui[this.keys_instance.set_box](this.keys_instance.translate("settings"), function():*
               {
                  if (settings_ui.parent)
                  {
                     settings_ui.parent.removeChild(settings_ui);
                  }
               }, 11);
            }
            if (this.keys_instance.set_draggable && this.settings_ui.hasOwnProperty(this.keys_instance.set_draggable))
            {
               this.settings_ui[this.keys_instance.set_draggable]();
            }
            if (this.keys_instance.on_mouse_click && this.settings_button.hasOwnProperty(this.keys_instance.on_mouse_click))
            {
               this.settings_button[this.keys_instance.on_mouse_click](function():*
               {
                  if (!settings_ui.parent)
                  {
                     keys_instance.main_ui_class[keys_instance.add_ui](settings_ui);
                  }
               });
            }
            if (this.menu_ui && this.keys_instance.add_ui_element && this.menu_ui.hasOwnProperty(this.keys_instance.add_ui_element))
            {
               this.menu_ui[this.keys_instance.add_ui_element](this.settings_button);
            }
            this.settings_button.x = this.menu_x - 45;
            this.settings_button.y = -30;
            
            if (this.keys_instance && this.keys_instance.ui_button_class)
            {
               this.config_button = new this.keys_instance.ui_button_class(this.keys_instance.translate("SVB"), 100, function():*
               {
                  if (main_instance.PacketManager) main_instance.PacketManager.save_config();
               });
            }
            if (this.keys_instance && this.keys_instance.ui_sprite2_class)
            {
               this.profile_image = new this.keys_instance.ui_sprite2_class(this.main_instance.host_url + "api/get-image2", 20, 20);
            }
            if (this.keys_instance && this.keys_instance.ui_text_field_class)
            {
               this.disney_username = new this.keys_instance.ui_text_field_class(this.main_instance.disney_username);
            }
            
            var toAdd:Array = [];
            if (this.config_button) toAdd.push(this.config_button);
            if (this.profile_image) toAdd.push(this.profile_image);
            if (this.disney_username) toAdd.push(this.disney_username);
            
            if (toAdd.length > 0 && this.settings_ui.hasOwnProperty(this.keys_instance.add_ui_element))
            {
               this.settings_ui[this.keys_instance.add_ui_element].apply(this.settings_ui, toAdd);
            }
            
            if (this.profile_image) { this.profile_image.y = this.menu_y - 80; this.profile_image.x = 5; }
            if (this.disney_username) { this.disney_username.y = this.menu_y - 63; this.disney_username.x = 60; }
            if (this.config_button) { this.config_button.x = this.menu_x - 170; this.config_button.y = this.menu_y - 45; }
         }
         catch(e:Error) {}
      }
      
      public function add_top_button(name:String, tooltipKey:String, iconUrl:String) : void
      {
         this[name + "_button"] = new this.keys_instance.ui_sprite2_class(this.main_instance.host_url + iconUrl, 20, 20);
         this[name + "_button"][this.keys_instance.on_mouse_click](function():*
         {
            change_menu_tab(name);
         });
         this[name + "_ui"] = new this.keys_instance.ui_element_class(this.menu_x - 70, this.menu_y - 25);
         this[name + "_ui"][this.keys_instance.set_prep_ui](this.keys_instance.prep_ui_class[this.keys_instance.prep_ui4_instance]);
         this[name + "_ui"][this.keys_instance.set_scrollable](true);
         this.keys_instance.ui_manager_class[this.keys_instance.on_mouse_box](this[name + "_button"], this.keys_instance.translate(tooltipKey));
         this.menu_ui[this.keys_instance.add_ui_element](this[name + "_button"]);
         this[name + "_button"].x = 20;
         this[name + "_button"].y = -30;
      }
      public function gamma33(p1:String, p2:String, p3:String) : void { this.add_top_button(p1, p2, p3); }
      
      public function add_image_tab(name:String, iconUrl:String) : void
      {
         this[name + "_button"] = new this.keys_instance.ui_sprite2_class(this.main_instance.host_url + iconUrl, 20, 20);
         this[name + "_button"][this.keys_instance.on_mouse_click](function():*
         {
            change_menu_tab(name);
         });
         this[name + "_ui"] = new this.keys_instance.ui_element_class(this.menu_x - 70, this.menu_y - 25);
         this[name + "_ui"][this.keys_instance.set_prep_ui](this.keys_instance.prep_ui_class[this.keys_instance.prep_ui4_instance]);
         this[name + "_ui"][this.keys_instance.set_scrollable](true);
         this.keys_instance.ui_manager_class[this.keys_instance.on_mouse_box](this[name + "_button"], this.keys_instance.translate(name));
         this.side_ui[this.keys_instance.add_ui_element](this[name + "_button"]);
         this[name + "_button"].x = 3;
         if (this.tab_button_names && this.tab_button_names.length > 0)
         {
            var lastBtn:String = this.tab_button_names[this.tab_button_names.length - 1];
            if (lastBtn.indexOf("_sprite") != -1)
            {
               this.tab_y_offset -= 10;
            }
            if (lastBtn.indexOf("_button") != -1)
            {
               this.tab_y_offset += 25;
            }
         }
         this.tab_button_names.push(name + "_button");
         this[name + "_button"].y = this.tab_y_offset;
         this.tab_y_offset += 30;
      }
      public function india35(p1:String, p2:String) : void { this.add_image_tab(p1, p2); }
      
      public function add_domain_tab(name:String, definition:String) : void
      {
         this[name + "_button"] = null;
         try {
            if (this.keys_instance && this.keys_instance.app_domain && this.keys_instance.app_domain.applicationDomain) {
               if (this.keys_instance.app_domain.applicationDomain.hasDefinition(definition)) {
                  var dClass:Class = this.keys_instance.app_domain.applicationDomain.getDefinition(definition) as Class;
                  if (dClass) {
                     this[name + "_button"] = new dClass();
                  }
               }
            }
            if (!this[name + "_button"] && this.keys_instance && this.keys_instance.domain_manager_class) {
               var dmClass:* = this.keys_instance.domain_manager_class;
               if (dmClass.hasOwnProperty("x_pouf") && dmClass["x_pouf"] is Function) {
                  this[name + "_button"] = dmClass["x_pouf"](definition);
               } else if (this.keys_instance.get_definition && dmClass[this.keys_instance.get_definition] is Function) {
                  var res:* = dmClass[this.keys_instance.get_definition](definition);
                  if (res is Class) {
                     this[name + "_button"] = new res();
                  } else {
                     this[name + "_button"] = res;
                  }
               }
            }
            if (this[name + "_button"]) {
               this[name + "_button"].cacheAsBitmap = true;
            }
         } catch(e:Error) {}
         if (!this[name + "_button"]) {
            this[name + "_button"] = new Sprite();
         }
         this[name + "_sprite"] = new this.keys_instance.ui_sprite_class(20, 20);
         this[name + "_sprite"][this.keys_instance.on_mouse_click](function():*
         {
            change_menu_tab(name);
         });
         this[name + "_ui"] = new this.keys_instance.ui_element_class(this.menu_x - 70, this.menu_y - 25);
         this[name + "_ui"][this.keys_instance.set_prep_ui](this.keys_instance.prep_ui_class[this.keys_instance.prep_ui4_instance]);
         this[name + "_ui"][this.keys_instance.set_scrollable](true);
         this[name + "_sprite"].addChild(this[name + "_button"]);
         this.keys_instance.ui_manager_class[this.keys_instance.on_mouse_box](this[name + "_sprite"], this.keys_instance.translate(name));
         this.side_ui[this.keys_instance.add_ui_element](this[name + "_sprite"]);
         this[name + "_sprite"].x = 30;
         if (this.tab_button_names && this.tab_button_names.length > 0)
         {
            var lastTab:String = this.tab_button_names[this.tab_button_names.length - 1];
            if (lastTab.indexOf("_sprite") != -1)
            {
               this.tab_y_offset += 15;
            }
         }
         this.tab_button_names.push(name + "_sprite");
         this[name + "_sprite"].y = this.tab_y_offset;
         this.tab_y_offset += 30;
      }
      public function hotel34(p1:String, p2:String) : void { this.add_domain_tab(p1, p2); }
      
      public function change_menu_tab(name:String = "general") : void
      {
         this.options_ui[this.keys_instance.reset_ui]();
         this.options_ui[this.keys_instance.add_ui_element](this[name + "_ui"]);
         this.current_tab = name;
      }
      
      public function close_menu() : void
      {
         try
         {
            if (this.keys_instance && this.keys_instance.main_instance && this.keys_instance.main_instance.stage)
            {
               this.keys_instance.main_instance.stage.focus = null;
            }
         }
         catch(e:Error) {}
         
         if (this.menu_ui)
         {
            this.menu_ui.visible = false;
            if (this.menu_ui.parent)
            {
               this.menu_ui.parent.removeChild(this.menu_ui);
            }
         }
         if (this.settings_ui)
         {
            this.settings_ui.visible = false;
            if (this.settings_ui.parent)
            {
               this.settings_ui.parent.removeChild(this.settings_ui);
            }
         }
      }
      public function kilo66() : void { this.close_menu(); }
      
      public function toggle_menu() : void
      {
         if (this.menu_ui && this.menu_ui.parent && this.menu_ui.visible)
         {
            this.close_menu();
            return;
         }
         if (this.keys_instance && this.keys_instance.main_ui_class && this.menu_ui)
         {
            this.menu_ui.visible = true;
            this.menu_ui.alpha = 1;
            if (this.options_ui) { this.options_ui.visible = true; this.options_ui.alpha = 1; }
            if (this.side_ui) { this.side_ui.visible = true; this.side_ui.alpha = 1; }
            
            try {
               var animObj:* = null;
               if (this.keys_instance && this.keys_instance.app_domain && this.keys_instance.app_domain.applicationDomain) {
                  if (this.keys_instance.app_domain.applicationDomain.hasDefinition("$AnimFeuilles")) {
                     var aClass:Class = this.keys_instance.app_domain.applicationDomain.getDefinition("$AnimFeuilles") as Class;
                     if (aClass) {
                        animObj = new aClass();
                     }
                  }
               }
               if (!animObj && this.keys_instance && this.keys_instance.domain_manager_class) {
                  var dmc:* = this.keys_instance.domain_manager_class;
                  if (dmc.hasOwnProperty("x_pouf") && dmc["x_pouf"] is Function) {
                     animObj = dmc["x_pouf"]("$AnimFeuilles");
                  } else if (this.keys_instance.get_definition && dmc[this.keys_instance.get_definition] is Function) {
                     var aRes:* = dmc[this.keys_instance.get_definition]("$AnimFeuilles");
                     animObj = (aRes is Class) ? new aRes() : aRes;
                  }
               }
               if (animObj && this["general_sprite"]) {
                  this["general_button2"] = animObj;
                  this["general_button2"].cacheAsBitmap = true;
                  this["general_sprite"].addChild(this["general_button2"]);
                  var gSpr:* = this["general_sprite"];
                  var aObj:* = animObj;
                  setTimeout(function():void {
                     try {
                        if (aObj && aObj.parent == gSpr) {
                           gSpr.removeChild(aObj);
                        }
                     } catch(err:Error) {}
                  }, 1500);
               }
            } catch(e:Error) {}
            
            if (!this.menu_ui.parent)
            {
               this.keys_instance.main_ui_class[this.keys_instance.add_ui](this.menu_ui);
            }
         }
      }
      public function maverick65() : void { this.toggle_menu(); }
      
      public function create_checkbox_row(transKey:String, tabName:String, callback:Function, listData:* = null, targetProp:String = "", hasInput:Boolean = false, defaultText:String = "", inputWidth:uint = 50, maxChars:uint = 5) : Object
      {
         var inputField:* = null;
         var tooltipObj:* = null;
         var itemList:* = null;
         var instanceRef:* = null;
         var itemIndex:* = undefined;
         var value:* = undefined;
         
         var rowContainer:* = new this.keys_instance.ui_element_class(this[tabName + "_ui"].width, 24);
         rowContainer[this.keys_instance.set_prep_ui](this.keys_instance.prep_ui_class[this.keys_instance.prep_ui1_instance]);
         this[tabName + "_ui"][this.keys_instance.add_ui_element](rowContainer);
         
         var checkBtn:* = new this.keys_instance.ui_check_button_class(callback);
         checkBtn[this.keys_instance.text_field2].text = this.keys_instance.translate(transKey);
         rowContainer[this.keys_instance.add_ui_element](checkBtn);
         
         var optionObj:Object = {
            "ui": checkBtn,
            "input": inputField,
            "shortcut": "",
            "name": tabName + "_" + transKey
         };
         
         if (hasInput)
         {
            inputField = new this.keys_instance.ui_input_class(inputWidth);
            inputField[this.keys_instance.text_field].maxChars = maxChars;
            inputField[this.keys_instance.text_field].text = defaultText;
            rowContainer[this.keys_instance.add_ui_element](inputField);
            optionObj.input = inputField;
         }
         
         if (listData is Array)
         {
            itemList = new this.keys_instance.ui_items_list_class(100);
            rowContainer[this.keys_instance.add_ui_element](itemList);
            instanceRef = this;
            itemIndex = 0;
            for each (value in listData)
            {
               (function(idx:int, inst:*):void
               {
                  var currentX:int = idx;
                  var instRef:* = inst;
                  instRef[transKey + "_" + currentX] = value;
                  itemList[instRef.keys_instance.add_to_list](instRef.keys_instance.translate(transKey + "_" + currentX), function():void
                  {
                     main_instance[targetProp] = instRef[transKey + "_" + currentX];
                     instRef.keys[tabName + "_" + transKey].value = currentX;
                  }, null);
               })(itemIndex, this);
               itemIndex++;
            }
            optionObj.list = itemList;
         }
         
         if (this.keys_instance.translate(transKey + "_D") != transKey + "_D")
         {
            tooltipObj = new this.keys_instance.ui_sprite2_class(this.main_instance.host_url + "images/info.png", 20, 20);
            if (listData is Function)
            {
               tooltipObj[this.keys_instance.on_mouse_click](listData);
            }
            else
            {
               tooltipObj[this.keys_instance.on_mouse_click](function():* {});
            }
            rowContainer[this.keys_instance.add_ui_element](tooltipObj);
            new Tooltip(tooltipObj, this[tabName + "_ui"], this.keys_instance.translate(transKey + "_D"), 14130540);
            tooltipObj.x = checkBtn.x + checkBtn.width;
            if (hasInput)
            {
               tooltipObj.x += inputField.width;
            }
            if (listData is Array)
            {
               tooltipObj.x = tooltipObj.x + itemList.width + 2;
            }
            tooltipObj.y = checkBtn.y + 1;
         }
         
         optionObj.binder = new KeyBinder(rowContainer, this[tabName + "_ui"], function(shortcutKey:String):*
         {
            checkBtn[this.keys_instance.text_field2].text = this.keys_instance.translate(transKey) + (!!shortcutKey ? " [" + shortcutKey + "]" : "");
            if (tooltipObj)
            {
               tooltipObj.x = checkBtn.x + checkBtn.width;
               if (hasInput)
               {
                  tooltipObj.x += inputField.width;
               }
            }
            if (this.keys[optionObj.name].shortcut in keyboard_instance.shortcuts)
            {
               delete keyboard_instance.shortcuts[this.keys[optionObj.name].shortcut];
            }
            if (shortcutKey)
            {
               keyboard_instance.shortcuts[shortcutKey] = optionObj;
            }
            this.keys[optionObj.name].shortcut = !!shortcutKey ? shortcutKey : "";
            this.interface_target[transKey + "_obj"] = this.keys[optionObj.name];
         }, this);
         
         this.keys[optionObj.name] = optionObj;
         this.interface_target[transKey + "_obj"] = optionObj;
         this.interface_target[transKey + "_check_box"] = checkBtn;
         this.interface_target[transKey + "_input"] = inputField;
         this.interface_target[transKey + "_tooltip"] = tooltipObj;
         return optionObj;
      }
      public function juliet36(p1:String, p2:String, p3:Function, p4:* = null, p5:String = "", p6:Boolean = false, p7:String = "", p8:uint = 50, p9:uint = 5) : Object
      {
         return this.create_checkbox_row(p1, p2, p3, p4, p5, p6, p7, p8, p9);
      }
   }
}

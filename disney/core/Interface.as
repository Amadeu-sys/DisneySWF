package disney.core
{
   import disney.ui.*;;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.net.*;
   import flash.system.*;
   import flash.ui.*;
   import flash.utils.*;
   
   public dynamic class Interface extends MovieClip
   {
      
      public static var config:Object;
       
      
      public var menu:Menu;
      
      public var keys:*;
      
      public var main_instance:MainClient;
      
      public var keys_instance:Keys;
      
      public var lsmaps_ui:*;
      
      public var timers_ui:*;
      
      public var window_align:*;
      
      public var window_align_index:int = 0;
      
      public function Interface()
      {
         this.keys = {};
         this.main_instance = MainClient.instance;
         this.keys_instance = this.main_instance.Keys;
         super();
         this.menu = new disney.core.Menu(this,"Disney",450,250);
         this.menu.foxtrot32();
         this.menu.add_settings();
         this.menu.gamma33("robot","ROB","images/robot.gif");
         this.menu.hotel34("farm","$Fromage");
         this.menu.hotel34("general","AnimStatique");
         this.menu.india35("grounds","images/grounds.png");
         this.menu.india35("visuals","images/visuals.png");
         this.menu.india35("misc","images/racing.png");
         var instance2:* = this;
         var ui:*;
         var ui2:*;
         this.menu.juliet36("ROB","robot",function(param1:Boolean):*
         {
            main_instance.robot = param1;
            if(!param1)
            {
               main_instance.PacketManager.disable_auto_play();
               if(Boolean(main_instance.tfm) && Boolean(main_instance.tfm[keys_instance.player]))
               {
                  if(main_instance.tfm[keys_instance.player][keys_instance.player_clip])
                  {
                     main_instance.tfm[keys_instance.player][keys_instance.player_moving_right] = false;
                     main_instance.tfm[keys_instance.player][keys_instance.player_moving_left] = false;
                  }
               }
            }
         },this.lima38);
         this.update_autoplay_text();
         if (this.keys_instance.ui_text_field_class)
         {
            try { this.status_field = new this.keys_instance.ui_text_field_class("err"); } catch(eTxt:Error) {}
         }
         if (this.menu.robot_ui && this.keys_instance.add_ui_element && this.status_field)
         {
            try { this.menu.robot_ui[this.keys_instance.add_ui_element](this.status_field); } catch(eAdd1:Error) {}
         }
         if (this.keys_instance.ui_element_class)
         {
            try
            {
               ui = new this.keys_instance.ui_element_class(this.menu.robot_ui.width,24);
               if (this.keys_instance.set_prep_ui && this.keys_instance.prep_ui_class && this.keys_instance.prep_ui1_instance)
               {
                  ui[this.keys_instance.set_prep_ui](this.keys_instance.prep_ui_class[this.keys_instance.prep_ui1_instance]);
               }
               if (this.keys_instance.ui_button_class)
               {
                  this.rec_button = new this.keys_instance.ui_button_class("REC",40,this.main_instance.PacketManager.handle_rec_btn);
                  this.save_button = new this.keys_instance.ui_button_class("SAVE",45,this.main_instance.PacketManager.handle_save_btn);
                  this.del_button = new this.keys_instance.ui_button_class("DELETE",57,this.main_instance.PacketManager.handle_del_btn);
                  this.preview_button = new this.keys_instance.ui_button_class("PREVIEW",65,this.main_instance.PacketManager.handle_preview_btn);
               }
               this.mike39();
               if (this.keys_instance.add_ui_element)
               {
                  if (this.rec_button && this.save_button && this.del_button && this.preview_button)
                  {
                     ui[this.keys_instance.add_ui_element](this.rec_button,this.save_button,this.del_button,this.preview_button);
                  }
                  this.menu.robot_ui[this.keys_instance.add_ui_element](ui);
               }
            }
            catch(eUiRob:Error) {}
         }
         this.menu.juliet36("SRB","robot",function(param1:Boolean):*
         {
            main_instance.self_record = param1;
         });
         this.menu.juliet36("RBA","robot",function(param1:Boolean):*
         {
            main_instance.robot_alert = param1;
         });
         this.menu.juliet36("INW","farm",function(param1:Boolean):*
         {
            main_instance.insta_win = param1;
            if(param1)
            {
               main_instance.insta_death2 = false;
               if(instance2["INW_input"])
               {
                  if(instance2["INW_input"][keys_instance.text_field].text == "" || Boolean(isNaN(Number(instance2["INW_input"][keys_instance.text_field].text))))
                  {
                     instance2["INW_input"][keys_instance.text_field].text = "5.0";
                  }
               }
            }
            else
            {
               clearTimeout(main_instance.insta_win_timeout);
            }
         },null,"",true,"5.0");
         this.menu.juliet36("IND","farm",function(param1:Boolean):*
         {
            main_instance.insta_death2 = param1;
            if(param1)
            {
               if(instance2["IND_input"])
               {
                  if(instance2["IND_input"][keys_instance.text_field].text == "" || Boolean(isNaN(Number(instance2["IND_input"][keys_instance.text_field].text))))
                  {
                     instance2["IND_input"][keys_instance.text_field].text = "5.0";
                  }
               }
            }
            else
            {
               clearTimeout(main_instance.insta_death_timeout);
            }
         },null,"",true,"5.0");
         this.menu.juliet36("INM","farm",function(param1:Boolean):*
         {
            main_instance.insta_move = param1;
            if(param1)
            {
               if(instance2["INM_input"])
               {
                  if(instance2["INM_input"][keys_instance.text_field].text == "" || Boolean(isNaN(Number(instance2["INM_input"][keys_instance.text_field].text))))
                  {
                     instance2["INM_input"][keys_instance.text_field].text = "5.0";
                  }
               }
            }
            else
            {
               clearTimeout(main_instance.insta_move_timeout);
            }
         },null,"",true,"5.0");
         this.menu.juliet36("CRR","general",function(param1:Boolean):*
         {
            main_instance.change_room_ht = param1;
         });
         this.menu.juliet36("LV","general",function(param1:Boolean):*
         {
            main_instance.leve_enabled = param1;
            var rate:int = param1 ? 1000 : 60;
            try { if(main_instance.stage) main_instance.stage.frameRate = rate; } catch(e0:Error) {}
            try { if(main_instance.tfm && main_instance.tfm.stage) main_instance.tfm.stage.frameRate = rate; } catch(e0b:Error) {}
            try { if(main_instance.tfm && keys_instance.tfm_instance1 && main_instance.tfm[keys_instance.tfm_instance1]) main_instance.tfm[keys_instance.tfm_instance1].frameRate = rate; } catch(e1:Error) {}
            try { if(main_instance.tfm && keys_instance.tfm_instance2 && main_instance.tfm[keys_instance.tfm_instance2]) main_instance.tfm[keys_instance.tfm_instance2].frameRate = rate; } catch(e2:Error) {}
         });
         this.menu.juliet36("NOG","general",function(param1:Boolean):*
         {
            main_instance.no_gravity = param1;
         });
         this.menu.juliet36("FAB","general",function(param1:Boolean):*
         {
            main_instance.fall_back_faster = param1;
         });
         this.menu.juliet36("PL","general",function(param1:Boolean):*
         {
            main_instance.change_jump_delay = param1;
         });
         this.menu.juliet36("PL2","general",function(param1:Boolean):*
         {
            main_instance.change_jump_delay2 = param1;
         });
         this.menu.juliet36("SMS","general",function(param1:Boolean):*
         {
            main_instance.increase_speed = param1;
         });
         this.menu.juliet36("LRM","general",function(param1:Boolean):*
         {
            main_instance.reduce_mass_legit = param1;
         });
         this.menu.juliet36("JMS","general",function(param1:Boolean):*
         {
            main_instance.change_jump_speed = param1;
         });
          
         var alignRow:* = new this.keys_instance.ui_element_class(this.menu.general_ui.width, 24);
         alignRow[this.keys_instance.set_prep_ui](this.keys_instance.prep_ui_class[this.keys_instance.prep_ui1_instance]);
         var alignLabel:* = new this.keys_instance.ui_text_field_class(this.keys_instance.translate("WA0"));
         this.window_align = new this.keys_instance.ui_items_list_class(110);
         this.window_align[this.keys_instance.add_to_list](this.keys_instance.translate("AL0"), function():*
         {
            window_align_index = 0;
            main_instance.stage.align = "";
         }, null, true);
         this.window_align[this.keys_instance.add_to_list](this.keys_instance.translate("AL1"), function():*
         {
            window_align_index = 1;
            main_instance.stage.align = "B";
         }, null);
         this.window_align[this.keys_instance.add_to_list](this.keys_instance.translate("AL2"), function():*
         {
            window_align_index = 2;
            main_instance.stage.align = "BL";
         }, null);
         this.window_align[this.keys_instance.add_to_list](this.keys_instance.translate("AL3"), function():*
         {
            window_align_index = 3;
            main_instance.stage.align = "BR";
         }, null);
         this.window_align[this.keys_instance.add_to_list](this.keys_instance.translate("AL4"), function():*
         {
            window_align_index = 4;
            main_instance.stage.align = "L";
         }, null);
         this.window_align[this.keys_instance.add_to_list](this.keys_instance.translate("AL5"), function():*
         {
            window_align_index = 5;
            main_instance.stage.align = "R";
         }, null);
         this.window_align[this.keys_instance.add_to_list](this.keys_instance.translate("AL6"), function():*
         {
            window_align_index = 6;
            main_instance.stage.align = "T";
         }, null);
         this.window_align[this.keys_instance.add_to_list](this.keys_instance.translate("AL7"), function():*
         {
            window_align_index = 7;
            main_instance.stage.align = "TL";
         }, null);
         this.window_align[this.keys_instance.add_to_list](this.keys_instance.translate("AL8"), function():*
         {
            window_align_index = 8;
            main_instance.stage.align = "TR";
         }, null);
         alignRow[this.keys_instance.add_ui_element](alignLabel, this.window_align);
         this.menu.general_ui[this.keys_instance.add_ui_element](alignRow);
          
         this.menu.juliet36("SMC","grounds",function(param1:Boolean):*
         {
            main_instance.soft_mode = param1;
         },this.november40);
         this.update_soft_text();
         ui2 = new this.keys_instance.ui_element_class(this.menu.farm_ui.width,24);
         ui2[this.keys_instance.set_prep_ui](this.keys_instance.prep_ui_class[this.keys_instance.prep_ui1_instance]);
         this.save_soft_button = new this.keys_instance.ui_button_class("SAVE",45,this.main_instance.PacketManager.handle_save_soft_btn);
         this.edit_button = new this.keys_instance.ui_button_class("EDIT",45,this.main_instance.PacketManager.handle_edit_btn);
         this.del_soft_button = new this.keys_instance.ui_button_class("DELETE",57,this.main_instance.PacketManager.handle_del_soft_btn);
         this.oscar41();
         ui2[this.keys_instance.add_ui_element](this.save_soft_button,this.edit_button,this.del_soft_button);
         this.menu.grounds_ui[this.keys_instance.add_ui_element](ui2);
         this.menu.juliet36("CBD","grounds",function(param1:Boolean):*
         {
            main_instance.custom_background = param1;
         },[-1,0,3,4,7,8,"x_transformice/x_maps/x_halloween2015/bibliotheque-fg.png","x_transformice/x_maps/x_rentree2015/map-sport.jpg","x_transformice/x_maps/x_rentree2015/map-classe.jpg","x_transformice/x_evt/x_evt_26/fond.jpg"],"custom_background_id");
         this.menu.juliet36("DNM","grounds",function(param1:Boolean):*
         {
            main_instance.disable_nightmode = param1;
         });
         this.menu.juliet36("DFD","grounds",function(param1:Boolean):*
         {
            main_instance.force_dodue = param1;
         });
         this.menu.juliet36("RWD","grounds",function(param1:Boolean):*
         {
            main_instance.replace_wood = param1;
         });
         this.menu.juliet36("RIC","grounds",function(param1:Boolean):*
         {
            main_instance.slipery_ice = param1;
         });
         this.menu.juliet36("DFC","grounds",function(param1:Boolean):*
         {
            if(main_instance.half_friction_chocolate)
            {
               menu.keys["grounds_HFC"].ui[keys_instance.check_button_exec](new MouseEvent("mouseDown"));
            }
            main_instance.double_friction_chocolate = param1;
         });
         this.menu.juliet36("HFC","grounds",function(param1:Boolean):*
         {
            if(main_instance.double_friction_chocolate)
            {
               menu.keys["grounds_DFC"].ui[keys_instance.check_button_exec](new MouseEvent("mouseDown"));
            }
            main_instance.half_friction_chocolate = param1;
         });
         this.menu.juliet36("RTR","grounds",function(param1:Boolean):*
         {
            main_instance.tramp_force = param1;
         });
         this.menu.juliet36("LEG","grounds",function(param1:Boolean):*
         {
            if(main_instance.GroundEditorManager)
            {
               main_instance.GroundEditorManager.set_enabled(param1);
            }
         });
         this.menu.grounds_ui[this.keys_instance.add_ui_element](new this.keys_instance.ui_button_class(this.keys_instance.translate("CGF"),150,this.open_ground_friction_window));
         this.menu.juliet36("CSP","visuals",function(param1:Boolean):*
         {
            main_instance.custom_shop = param1;
         });
         this.menu.juliet36("UAT","visuals",function(param1:Boolean):*
         {
            main_instance.all_titles = param1;
         });
         this.menu.juliet36("CBO","visuals",function(param1:Boolean):*
         {
            main_instance.chat_opacity_enabled = param1;
            main_instance.apply_chat_opacity();
         },[0,10,20,30,50,70,90],"chat_bg_opacity_val");
         this.menu.juliet36("MA","misc",function(param1:Boolean):*
         {
            main_instance.macro = param1;
         },[1,3,5,7,9,15],"macro_speed");
         this.menu.juliet36("RPC","misc",function(param1:Boolean):*
         {
            main_instance.custom_rpc = param1;
            if(!main_instance.custom_rpc)
            {
               main_instance.disable_status();
            }
         });
         this.menu.juliet36("CEM","misc",function(param1:Boolean):*
         {
            main_instance.custom_emote = param1;
         },[0,1,2,3,4,5,6,7,8],"selected_emote");
         this.menu.juliet36("AEM","misc",function(param1:Boolean):*
         {
            if(param1)
            {
               main_instance.PacketManager.send_emoji_packet(main_instance.selected_emoji);
               main_instance.PacketManager.emoji_interval = setInterval(main_instance.PacketManager.send_emoji_packet,3000);
            }
            else
            {
               clearInterval(main_instance.PacketManager.emoji_interval);
            }
         },[1,2,3,4,5,6,7,8,9,10],"selected_emoji");
         if(Capabilities.language == "fr")
         {
            this.menu.juliet36("FR2","misc",function(param1:Boolean):*
            {
               main_instance.french_layout = param1;
            });
         }
         this.menu.misc_ui[this.keys_instance.add_ui_element](new this.keys_instance.ui_button_class(this.keys_instance.translate("PRV"),100,this.papa42));
         if(config)
         {
            this.quebec43();
         }
      }
      
      public function update_autoplay_text() : *
      {
         this["ROB_check_box"][this.keys_instance.text_field2].text = this.keys_instance.translate("ROB") + " (" + this.main_instance.Keys.maps_len + ")";
         this["ROB_tooltip"].x = this["ROB_check_box"].x + this["ROB_check_box"].width;
      }
      
      public function update_soft_text() : *
      {
         this["SMC_check_box"][this.keys_instance.text_field2].text = this.keys_instance.translate("SMC") + " (" + this.main_instance.Keys.soft_len + ")";
         this["SMC_tooltip"].x = this["SMC_check_box"].x + this["SMC_check_box"].width;
      }
      
      public function november40() : void
      {
         var ui:*;
         var arr:*;
         var code:String = null;
         var txt:* = undefined;
         if(this.lsmaps_ui && Boolean(this.lsmaps_ui.parent))
         {
            this.lsmaps_ui.parent.removeChild(this.lsmaps_ui);
            this.lsmaps_ui = null;
         }
         this.lsmaps_ui = new this.keys_instance.ui_element_class(600,380);
         this.lsmaps_ui[this.keys_instance.set_box](this.keys_instance.translate("SMC") + " (" + this.keys_instance.soft_len + ")",function():*
         {
            if(lsmaps_ui.parent)
            {
               lsmaps_ui.parent.removeChild(lsmaps_ui);
            }
         });
         this.lsmaps_ui.x = 100;
         this.lsmaps_ui.y = 100;
         this.lsmaps_ui[this.keys_instance.set_draggable]();
         ui = new this.keys_instance.ui_element_class(600,380);
         ui[this.keys_instance.set_scrollable](true);
         arr = new Array();
         for(code in this.main_instance.soft_list)
         {
            arr.push(code);
         }
         txt = new this.keys_instance.ui_text_field_class(arr.join(", "),600,0,null,true);
         txt.mouseEnabled = true;
         txt.selectable = true;
         ui[this.keys_instance.add_ui_element](txt);
         this.lsmaps_ui[this.keys_instance.add_ui_element](ui);
         if(!this.lsmaps_ui.parent)
         {
            this.keys_instance.main_ui_class[this.keys_instance.add_ui](this.lsmaps_ui);
         }
      }
      
      public function lima38() : void
      {
         var ui:*;
         var arr:Array;
         var code:* = undefined;
         var txt:* = undefined;
         if(this.lsmaps_ui && Boolean(this.lsmaps_ui.parent))
         {
            this.lsmaps_ui.parent.removeChild(this.lsmaps_ui);
            this.lsmaps_ui = null;
         }
         this.lsmaps_ui = new this.keys_instance.ui_element_class(600,380);
         this.lsmaps_ui[this.keys_instance.set_box](this.keys_instance.translate("ROB_ls") + " (" + this.keys_instance.maps_len + ")",function():*
         {
            if(lsmaps_ui && lsmaps_ui.parent)
            {
               lsmaps_ui.parent.removeChild(lsmaps_ui);
            }
         });
         this.lsmaps_ui.x = 100;
         this.lsmaps_ui.y = 100;
         this.lsmaps_ui[this.keys_instance.set_draggable]();
         ui = new this.keys_instance.ui_element_class(600,380);
         ui[this.keys_instance.set_scrollable](true);
         arr = new Array();
         for(code in this.keys_instance.maps)
         {
            arr.push(code);
         }
         txt = new this.keys_instance.ui_text_field_class(arr.join(", "),600,0,null,true);
         txt.mouseEnabled = true;
         txt.selectable = true;
         ui[this.keys_instance.add_ui_element](txt);
         this.lsmaps_ui[this.keys_instance.add_ui_element](ui);
         if(!this.lsmaps_ui.parent)
         {
            this.keys_instance.main_ui_class[this.keys_instance.add_ui](this.lsmaps_ui);
         }
      }
      
      public function time_html(param1:int) : *
      {
         var _loc2_:int = param1 / 60;
         var _loc3_:int = param1 % 60;
         var _loc4_:String = _loc3_ < 10 ? "0" + _loc3_.toString() : _loc3_.toString();
         return _loc2_.toString() + ":" + _loc4_;
      }
      
      public var ground_friction_ui:*;
      public var friction_inputs:Object = {};
      
       public static function decode_obf_digits(digits:String):String
       {
          var res:String = "";
          for(var i:int = 0; i < digits.length; i++)
          {
             var c:int = parseInt(digits.charAt(i));
             res += String.fromCharCode(c);
          }
          return res;
       }
       
         public function get_tfm_ground_asset(gId:String, w:int = 36, h:int = 18):DisplayObject
         {
            var dObj:DisplayObject = null;
            var tId:int = parseInt(gId);

            // 1. Direct call to Transformice's Ground Renderer using parsed keys
            try
            {
               if(this.keys_instance && this.keys_instance.ground_renderer_class && this.keys_instance.ground_render_method)
               {
                  var grCls:Class = this.keys_instance.ground_renderer_class;
                  var grMethod:String = this.keys_instance.ground_render_method;
                  if(grCls && grCls.hasOwnProperty(grMethod) && grCls[grMethod] is Function)
                  {
                     dObj = grCls[grMethod](tId, w, h, false, -1, false) as DisplayObject;
                  }
               }
            }
            catch(e1:Error) {}

            // 2. Fallback: Extract from domain_manager_class / Option_Sol
            if(!dObj)
            {
               try
               {
                  var dmc:* = (this.keys_instance) ? this.keys_instance.domain_manager_class : null;
                  if(dmc && dmc.hasOwnProperty("x_pouf") && dmc["x_pouf"] is Function)
                  {
                     var os:* = dmc["x_pouf"]("RessourcesTransformice_fla.Option_Sol_84");
                     if(!os) os = dmc["x_pouf"]("RessourcesTransformice_fla.Option_Sol_80");
                     if(os)
                     {
                        var propName:String = null;
                        switch(gId)
                        {
                           case "0": propName = "_Sol_C"; break;
                           case "1": propName = "_Sol_G"; break;
                           case "2": propName = "_Sol_T"; break;
                           case "3": propName = "_Sol_L"; break;
                           case "4": propName = "_Sol_D"; break;
                           case "5": propName = "_Sol_Terre"; break;
                           case "6": propName = "_Sol_Herbe"; break;
                           case "7": propName = "_Sol_Sable"; break;
                           case "8": propName = "_Sol_Nuage"; break;
                           case "9": propName = "_Sol_Eau"; break;
                           case "10": propName = "_Sol_Pierre"; break;
                           case "11": propName = "_Sol_Neige"; break;
                           case "12": propName = "_Sol_Couleur"; break;
                           case "13": propName = "_Sol_Cercle"; break;
                           case "17": propName = "_Sol_HerbeJaune"; break;
                           case "18": propName = "_Sol_HerbeRose"; break;
                           case "19": propName = "_Sol_Acide"; break;
                           case "20": propName = "_Sol_Miel"; break;
                           case "21": propName = "_Sol_Galaxie"; break;
                        }
                        if(propName && os.hasOwnProperty(propName) && os[propName] != null)
                        {
                           var sel:* = os[propName];
                           var btnSrc:DisplayObject = (sel.hasOwnProperty("_V") && sel["_V"] != null) ? (sel["_V"] as DisplayObject) : (sel as DisplayObject);
                           if(btnSrc)
                           {
                              var bmd:BitmapData = new BitmapData(Math.max(w, btnSrc.width), Math.max(h, btnSrc.height), true, 0x00000000);
                              bmd.draw(btnSrc);
                              var bmp:Bitmap = new Bitmap(bmd);
                              bmp.width = w;
                              bmp.height = h;
                              dObj = bmp;
                           }
                        }
                     }
                  }
               }
               catch(e2:Error) {}
            }

            if(dObj)
            {
               var container:Sprite = new Sprite();
               dObj.width = w;
               dObj.height = h;
               container.addChild(dObj);
               container.graphics.lineStyle(1, 0x0B1218, 0.9);
               container.graphics.drawRoundRect(0, 0, w, h, 3, 3);
               return container;
            }
            return null;
         }

         public function open_ground_friction_window():void
         {
            this.create_ground_friction_window();
         }

         public function create_ground_friction_window():void
         {
            if(this.ground_friction_ui && Boolean(this.ground_friction_ui.parent))
            {
               this.ground_friction_ui.parent.removeChild(this.ground_friction_ui);
               this.ground_friction_ui = null;
               return;
            }
            
            var winWidth:int = 240;
            var winHeight:int = 310;
            this.ground_friction_ui = new this.keys_instance.ui_element_class(winWidth, winHeight);
            this.ground_friction_ui[this.keys_instance.set_box]("CGF", this.create_ground_friction_window);
            this.ground_friction_ui.x = 220;
            this.ground_friction_ui.y = 80;
            this.ground_friction_ui[this.keys_instance.set_draggable]();
            
            var contentUi:* = new this.keys_instance.ui_element_class(winWidth - 20, winHeight - 35);
            contentUi[this.keys_instance.set_prep_ui](this.keys_instance.prep_ui_class[this.keys_instance.prep_ui4_instance]);
            contentUi[this.keys_instance.set_scrollable](true);
            this.ground_friction_ui[this.keys_instance.add_ui_element](contentUi);
            
            var groundTypes:Array = [
               ["0", "0.3", "Madera"],
               ["20", "0.1", "Miel"],
               ["1", "0", "Hielo"],
               ["7", "0.1", "Arena"],
               ["2", "0", "Trampolín"],
               ["8", "0.3", "Nube"],
               ["3", "0", "Lava"],
               ["9", "0", "Agua"],
               ["4", "20", "Chocolate"],
               ["10", "0.3", "Piedra"],
               ["5", "0.3", "Tierra"],
               ["11", "0.05", "Nieve"],
               ["6", "0.3", "Hierba"],
               ["21", "0", "Galaxia"],
               ["17", "0.3", "Hierba Amarilla"],
               ["12", "0.3", "Rectángulo"],
               ["18", "0.3", "Hierba Rosa"],
               ["13", "0.3", "Círculo"],
               ["19", "0.3", "Suelo Ácido"]
            ];
            
            var groundNames:Object = {
               "0": "Madera",
               "1": "Hielo",
               "2": "Trampolín",
               "3": "Lava",
               "4": "Chocolate",
               "5": "Tierra",
               "6": "Hierba",
               "17": "Hierba Amarilla",
               "18": "Hierba Rosa",
               "19": "Suelo Ácido",
               "20": "Miel",
               "7": "Arena",
               "8": "Nube",
               "9": "Agua",
               "10": "Piedra",
               "11": "Nieve",
               "21": "Galaxia",
               "12": "Rectángulo",
               "13": "Círculo"
            }; 
           
           var self:* = this;
           for(var i:int = 0; i < groundTypes.length; i += 2)
           {
              var row:* = new this.keys_instance.ui_element_class(winWidth - 30, 24);
              row[this.keys_instance.set_prep_ui](this.keys_instance.prep_ui_class[this.keys_instance.prep_ui1_instance]);
              
              var elements:Array = [];
              
              for(var col:int = 0; col < 2; col++)
              {
                 var idx:int = i + col;
                 if(idx < groundTypes.length)
                 {
                    var gInfo:Array = groundTypes[idx];
                    var gId:String = gInfo[0];
                    var curVal:String = (self.main_instance.custom_ground_frictions && self.main_instance.custom_ground_frictions.hasOwnProperty(gId)) ? String(self.main_instance.custom_ground_frictions[gId]) : gInfo[1];
                    
                    var iconContainer:Sprite = new Sprite();
                    var icon:DisplayObject = this.get_tfm_ground_asset(gId, 44, 18);
                    if(icon)
                    {
                       icon.x = 0;
                       icon.y = 1;
                       iconContainer.addChild(icon);
                    }
                    iconContainer.width = 46;
                    iconContainer.height = 20;
                    
                    if(this.keys_instance && this.keys_instance.ui_manager_class && this.keys_instance.on_mouse_box && groundNames.hasOwnProperty(gId))
                    {
                       try { this.keys_instance.ui_manager_class[this.keys_instance.on_mouse_box](iconContainer, groundNames[gId]); } catch(eMB:Error) {}
                    }
                    
                    var inp:* = new this.keys_instance.ui_input_class(50);
                    inp[this.keys_instance.text_field].maxChars = 6;
                    inp[this.keys_instance.text_field].text = curVal;
                    this.friction_inputs[gId] = inp;
                    
                    elements.push(iconContainer, inp);
                 }
              }
              
              if(elements.length > 0)
              {
                 row[this.keys_instance.add_ui_element].apply(row, elements);
                 contentUi[this.keys_instance.add_ui_element](row);
              }
           }
          
          var btnRow1:* = new this.keys_instance.ui_element_class(winWidth - 30, 26);
          btnRow1[this.keys_instance.set_prep_ui](this.keys_instance.prep_ui_class[this.keys_instance.prep_ui1_instance]);
          
          var btnApply:* = new this.keys_instance.ui_button_class(this.keys_instance.translate("CGF_APPLY"), 110, function():void
          {
             self.main_instance.debug_log("[UI] CGF_APPLY button clicked");
             for(var gid:String in self.friction_inputs)
             {
                var txtFld:* = self.friction_inputs[gid];
                if(txtFld && txtFld[self.keys_instance.text_field])
                {
                   var v:Number = parseFloat(txtFld[self.keys_instance.text_field].text);
                   if(!isNaN(v))
                   {
                      self.main_instance.custom_ground_frictions[gid] = v;
                   }
                }
             }
             self.main_instance.custom_friction_enabled = true;
             self.main_instance.apply_custom_ground_physics(true);
          });
          
          var btnReset:* = new this.keys_instance.ui_button_class(this.keys_instance.translate("CGF_RESET"), 110, function():void
          {
             self.main_instance.debug_log("[UI] CGF_RESET button clicked");
             self.main_instance.reset_ground_frictions();
             for(var j:int = 0; j < groundTypes.length; j++)
             {
                var idStr:String = groundTypes[j][0];
                var defStr:String = groundTypes[j][1];
                if(self.friction_inputs[idStr] && self.friction_inputs[idStr][self.keys_instance.text_field])
                {
                   self.friction_inputs[idStr][self.keys_instance.text_field].text = defStr;
                }
             }
             self.main_instance.apply_custom_ground_physics(true);
          });
          
          btnRow1[this.keys_instance.add_ui_element](btnApply, btnReset);
          
          var btnRow2:* = new this.keys_instance.ui_element_class(winWidth - 30, 26);
          btnRow2[this.keys_instance.set_prep_ui](this.keys_instance.prep_ui_class[this.keys_instance.prep_ui1_instance]);
          
          var btnSlide:* = new this.keys_instance.ui_button_class(this.keys_instance.translate("CGF_SLIDE"), 110, function():void
          {
             self.main_instance.debug_log("[UI] CGF_SLIDE button clicked");
             self.main_instance.set_all_grounds_friction(0.0);
             for(var k:String in self.friction_inputs)
             {
                if(self.friction_inputs[k] && self.friction_inputs[k][self.keys_instance.text_field])
                {
                   self.friction_inputs[k][self.keys_instance.text_field].text = "0.0";
                }
             }
             self.main_instance.apply_custom_ground_physics(true);
          });
          
          var btnGrip:* = new this.keys_instance.ui_button_class(this.keys_instance.translate("CGF_GRIP"), 110, function():void
          {
             self.main_instance.debug_log("[UI] CGF_GRIP button clicked");
             self.main_instance.set_all_grounds_friction(20.0);
             for(var m:String in self.friction_inputs)
             {
                if(self.friction_inputs[m] && self.friction_inputs[m][self.keys_instance.text_field])
                {
                   self.friction_inputs[m][self.keys_instance.text_field].text = "20.0";
                }
             }
             self.main_instance.apply_custom_ground_physics(true);
          });
          
          btnRow2[this.keys_instance.add_ui_element](btnSlide, btnGrip);
          
          contentUi[this.keys_instance.add_ui_element](btnRow1, btnRow2);
          
          if(!this.ground_friction_ui.parent)
          {
             this.keys_instance.main_ui_class[this.keys_instance.add_ui](this.ground_friction_ui);
          }
       }
      
      public function papa42() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(this.timers_ui && Boolean(this.timers_ui.parent))
         {
            this.timers_ui.parent.removeChild(this.timers_ui);
            this.timers_ui = null;
            return;
         }
         this.timers_ui = new this.keys_instance.ui_element_class(600,380);
         this.timers_ui[this.keys_instance.set_box](this.keys_instance.translate("PRV"),this.papa42);
         this.timers_ui.x = 100;
         this.timers_ui.y = 100;
         this.timers_ui[this.keys_instance.set_draggable]();
         var _loc3_:* = new this.keys_instance.ui_element_class(600,380);
         _loc3_[this.keys_instance.set_prep_ui](this.keys_instance.prep_ui_class[this.keys_instance.prep_ui4_instance]);
         _loc3_[this.keys_instance.set_scrollable](true);
         var map:String;
         for(map in this.main_instance.roomTimers)
         {
            this[map + "_text"] = new this.keys_instance.ui_text_field_class();
            this[map + "_text"].htmlText = map + " - <J>" + this.time_html(this.main_instance.roomTimers[map]) + "</J>";
            _loc3_[this.keys_instance.add_ui_element](this[map + "_text"]);
         }
         this.timers_ui[this.keys_instance.add_ui_element](_loc3_);
         if(!this.timers_ui.parent)
         {
            this.keys_instance.main_ui_class[this.keys_instance.add_ui](this.timers_ui);
         }
      }
      
      public function romeo44(param1:String, param2:Function) : *
      {
         var ui:*;
         var txt:*;
         var btn:*;
         var btn2:*;
         var menu_ui:*;
         var _arg1:String = param1;
         var _arg2:Function = param2;
         txt = new this.keys_instance.ui_text_field_class();
         txt.htmlText = _arg1;
         menu_ui = new this.keys_instance.ui_element_class(100 + txt.width,75);
         menu_ui[this.keys_instance.set_box]("");
         menu_ui.x = 200;
         menu_ui.y = 205;
         menu_ui[this.keys_instance.set_draggable]();
         ui = new this.keys_instance.ui_element_class(100 + txt.width,100);
         btn = new this.keys_instance.ui_button_class(this.keys_instance.translate("P1"),65,function():void
         {
            if(menu_ui.parent)
            {
               menu_ui.parent.removeChild(menu_ui);
            }
            _arg2(false);
         });
         btn2 = new this.keys_instance.ui_button_class(this.keys_instance.translate("P2"),65,function():void
         {
            if(menu_ui.parent)
            {
               menu_ui.parent.removeChild(menu_ui);
            }
            _arg2(true);
         });
         ui[this.keys_instance.add_ui_element](txt,btn,btn2);
         txt.x = (100 + txt.width) / 4 - _arg1.length;
         txt.y = 10;
         btn.y = 50;
         btn.x = 10;
         btn2.y = 50;
         btn2.x = txt.width + 25;
         menu_ui[this.keys_instance.add_ui_element](ui);
         if(!menu_ui.parent)
         {
            this.keys_instance.main_ui_class[this.keys_instance.add_ui](menu_ui);
         }
      }
      
      public function mike39(param1:Boolean = false) : void
      {
         if(this.rec_button)
         {
            if(param1)
            {
               this.rec_button[this.keys_instance.set_button_state](false);
            }
            this.del_button[this.keys_instance.set_button_state](false);
            this.preview_button[this.keys_instance.set_button_state](false);
            this.save_button[this.keys_instance.set_button_state](false);
            this.set_status();
         }
      }
      
      public function oscar41(param1:Boolean = false) : void
      {
         if(this.save_soft_button)
         {
            this.save_soft_button[this.keys_instance.set_button_state](false);
            this.del_soft_button[this.keys_instance.set_button_state](false);
            this.edit_button[this.keys_instance.set_button_state](param1);
         }
      }
      
      public function set_status(param1:String = "idle") : void
      {
         var _loc2_:* = {
            ("idle"):"#FFA500",
            ("rec"):"#2ECF73",
            ("err"):"#CB546B",
            ("err1"):"#CB546B",
            ("wait"):"#C2C2DA"
         };
         if(this.status_field)
{
            this.status_field.htmlText = this.keys_instance.translate("ROB_ST") + ": <font color='" + _loc2_[param1] + "'>" + this.keys_instance.translate("ROB_" + param1) + "</font>";
         }
      }
      
      public function load_saved_config() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:Object = null;
         var _loc8_:int = 0;
         var _list:Array = null;

         // Fallback to local SharedObject if config wasn't received over network
         if(!config && this.main_instance && this.main_instance.tfmdisney && this.main_instance.tfmdisney.data.config)
         {
            config = this.main_instance.tfmdisney.data.config;
         }
         if(!config) return;

         for(_loc1_ in config)
         {
            try
            {
               _loc2_ = config[_loc1_];
               _loc3_ = this.menu.keys[_loc1_];
               if(_loc1_ == "menu_x" || _loc1_ == "menu_y")
               {
                  this.menu[_loc1_] = Number(_loc2_);
               }
               else if(_loc1_ == "bought_items")
               {
                  if(_loc2_ is String)
                  {
                     _list = _loc2_.split(",");
                     _loc8_ = 0;
                     while(_loc8_ < _list.length)
                     {
                        _list[_loc8_] = int(_list[_loc8_]);
                        _loc8_++;
                     }
                     this.main_instance[_loc1_] = _list;
                  }
               }
               else if(_loc1_ == "custom_title" || _loc1_ == "player_look")
               {
                  if(_loc2_ is String)
                  {
                     this.main_instance[_loc1_] = _loc1_ == "player_look" ? _loc2_.replace("%3B",";") : _loc2_;
                  }
               }
                else if(_loc1_ == "open_menu")
                {
                   if(_loc2_ && !(_loc2_ is Number) && _loc2_.shortcut)
                   {
                      this.keys_instance.sierra45 = _loc2_.shortcut;
                   }
                }
                else if(_loc1_ == "window_align")
                {
                   var aVal:int = int(_loc2_);
                   this.window_align_index = aVal;
                   var aCodes:Array = ["", "B", "BL", "BR", "L", "R", "T", "TL", "TR"];
                   if(aVal >= 0 && aVal < aCodes.length && this.main_instance && this.main_instance.stage)
                   {
                      this.main_instance.stage.align = aCodes[aVal];
                   }
                   if(this.window_align && this.keys_instance.select_item)
                   {
                      this.window_align[this.keys_instance.select_item](aVal);
                   }
                }
               else if(_loc3_ && _loc2_ && !(_loc2_ is Number) && !(_loc2_ is String) && !(_loc2_ is Boolean))
               {
                  if(_loc2_.shortcut && _loc3_.binder)
                  {
                     _loc3_.binder.key_pressed = _loc2_.shortcut;
                     if(_loc3_.binder.callback is Function)
                     {
                        _loc3_.binder.callback.apply(_loc3_.binder.cal2,[_loc2_.shortcut]);
                     }
                  }
                  if(_loc2_.list && _loc3_.list && this.keys_instance.select_item)
                  {
                     _loc3_.list[this.keys_instance.select_item](_loc2_.value);
                  }
                  if(_loc3_.ui_input && this.keys_instance.text_field)
                  {
                     _loc3_.ui_input[this.keys_instance.text_field].text = _loc2_.value;
                  }
                  if(_loc3_.ui && this.keys_instance.check_button_exec)
                  {
                     var currSel:Boolean = false;
                     try { if (this.keys_instance.is_selected) currSel = Boolean(_loc3_.ui[this.keys_instance.is_selected]); } catch(eS:Error) {}
                     var wantSel:Boolean = Boolean(_loc2_.state);
                     if (currSel != wantSel)
                     {
                        _loc3_.ui[this.keys_instance.check_button_exec](new MouseEvent("mouseDown"));
                     }
                  }
               }
            }
            catch(e:Error)
            {
            }
         }
      }
      public function quebec43() : void { this.load_saved_config(); }
   }
}

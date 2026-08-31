package disney.core
{
   import com.adobe.serialization.json.*;
   import com.hurlant.util.*;
   import flash.display.*;
   import flash.events.*;
   import flash.net.*;
   import flash.ui.*;
   import flash.utils.*;
   
   public class PacketManager
   {
       
      
      public var images:Array;
      
      public var arcadia79:Array;
      
      private var blaze80:Array;
      
      private var cinder81:int;
      
      public var current_timeout:int;
      
      public var emoji_interval:int = -1;
      
      public var selected_emoji:uint = 10;
      
      public var main_instance:MainClient;
      
      public var keys_instance:Keys;
      
      public var drake82:Boolean;
      
      public var ember83:Object;
      
      public var playing:Boolean;
      
      public var pressed_jump:Boolean;
      
   
      public function frost84(p1:String, p2:Boolean = false):* { return this.create_command_packet(p1, p2); }
      public function ignis87(p1:*):int { return this.read_encoded_int(p1); }
      public function jaguar88(p1:*, p2:Boolean = false):void { this.send_packet(p1, p2); }
      public function kinetic89(p1:int, p2:int, p3:int = 0, p4:int = 0, p5:int = 0, p6:int = 0):void { this.send_coords_packet(p1, p2, p3, p4, p5, p6); }
      public function mirage91(p1:int = 0):void { this.trigger_map_play(p1); }
      public function pulse94(p1:Object):* { return this.format_movement_record(p1); }
      public function quest95(p1:uint, p2:Boolean):void { this.equip_item(p1, p2); }
      public function raven96(p1:uint, p2:Boolean):void { this.toggle_title(p1, p2); }
      public function storm97():void { this.instant_win_routine(); }
      public function thunder98(p1:Object):void { this.save_position_data(p1); }
      public function horizon86():void { this.send_mouse_movement(); }
      public function glacier85():void { this.send_player_crouch(); }
      public function viper100(e:Event):void { this.on_config_saved(e); }
      public function xenon76(s:String):String { return this.trim(s); }

      public function PacketManager()
      {
         this.images = new Array();
         this.arcadia79 = new Array();
         this.ember83 = new Object();
         this.main_instance = MainClient.instance;
         this.keys_instance = this.main_instance.Keys;
         super();
      }
      
      public function parse_packet(param1:int, param2:int, param3:ByteArray) : ByteArray
      {
         var _loc4_:*;
         (_loc4_ = new ByteArray()).writeByte(param1);
         _loc4_.writeByte(param2);
         param3.position = 0;
         _loc4_.writeBytes(param3);
         return _loc4_;
      }
      
      public function create_command_packet(param1:String, param2:Boolean = false) : *
      {
         var _loc4_:* = undefined;
         if(param2)
         {
            (_loc4_ = new this.keys_instance.packet_out_class(1,1))[this.keys_instance.packet_out_bytes].writeUTF(param1);
            return _loc4_;
         }
         var _loc3_:* = new ByteArray();
         _loc3_.writeUTF(param1);
         return this.parse_packet(1,1,_loc3_);
      }
      
      public function new_map_packet(param1:int, param2:int, param3:int, param4:ByteArray, param5:String, param6:int, param7:Boolean, param8:Boolean, param9:Boolean, param10:Boolean, param11:int) : ByteArray
      {
         var _loc12_:*;
         (_loc12_ = new ByteArray()).writeInt(param1);
         _loc12_.writeShort(param2);
         _loc12_.writeByte(param3);
         _loc12_.writeInt(param4.length);
         _loc12_.writeBytes(param4,0,param4.length);
         _loc12_.writeUTF(param5);
         _loc12_.writeByte(param6);
         _loc12_.writeBoolean(param7);
         _loc12_.writeBoolean(param8);
         _loc12_.writeBoolean(param9);
         _loc12_.writeBoolean(param10);
         _loc12_.writeInt(param11);
         return this.parse_packet(5,2,_loc12_);
      }
      
      public function new_load_map_packet(param1:String) : void
      {
         this.keys_instance.packet_handler_class[this.keys_instance.packet_handler](this.frost84(String.fromCharCode(14) + String.fromCharCode(9) + String.fromCharCode(1) + param1));
         this.keys_instance.packet_handler_class[this.keys_instance.packet_handler](this.frost84(String.fromCharCode(14) + String.fromCharCode(17) + String.fromCharCode(1) + ""));
      }
      
      public function player_victory() : void
      {
         this.main_instance.tfm[this.keys_instance.player][this.keys_instance.player_moving_right] = true;
         this.glacier85();
         this.horizon86();
      }
      
      public function writeEncoded(param1:*, param2:int) : void
      {
         var _loc3_:* = param2 >> 7;
         var _loc4_:Boolean = Boolean("ZBhL");
         var _loc5_:int = (param2 & 2147483648) == 0 ? 0 : int(-1);
         while(_loc4_)
         {
            _loc4_ = _loc3_ != _loc5_ || (_loc3_ & 1) != (param2 >> 6 & 1);
            param1.writeByte(param2 & 127 | (_loc4_ ? 128 : 0));
            param2 = _loc3_;
            _loc3_ >>= 7;
         }
      }
      
      public function read_encoded_int(param1:*) : int
      {
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         var _loc4_:int = 0;
         var _loc5_:* = -1;
         do
         {
            _loc2_ = param1.readByte() & 255;
            _loc3_ |= (_loc2_ & 127) << _loc4_ * 7;
            _loc5_ <<= 7;
            _loc4_++;
         }
         while((_loc2_ & 128) == 128 && _loc4_ < 5);
         
         if((_loc5_ >> 1 & _loc3_) != 0)
         {
            _loc3_ |= _loc5_;
         }
         return _loc3_;
      }
      
      public function send_packet(param1:*, param2:Boolean = false) : void
      {
         var _loc3_:* = undefined;
         if(param2)
         {
            _loc3_ = this.keys_instance.socket_class[this.keys_instance.main_socket_instance];
            _loc3_[this.keys_instance.data_sender](param1);
         }
         else
         {
            _loc3_ = this.keys_instance.socket_class[this.keys_instance.bulle_socket_instance];
            _loc3_[this.keys_instance.data_sender](param1);
         }
      }
      
      public function send_coords_packet(param1:int, param2:int, param3:int = 0, param4:int = 0, param5:int = 0, param6:int = 0) : void
      {
         var _loc7_:ByteArray = new ByteArray();
         this.writeEncoded(_loc7_,param1);
         this.writeEncoded(_loc7_,param2);
         _loc7_.writeByte(param3);
         this.writeEncoded(_loc7_,param4);
         this.writeEncoded(_loc7_,param5);
         _loc7_.writeByte(param6);
         this.keys_instance.packet_handler_class[this.keys_instance.packet_handler](this.parse_packet(8,3,_loc7_));
      }
      
      public function lunar90() : void
      {
         this.keys_instance.socket_class[this.keys_instance.bulle_socket_instance][this.keys_instance.data_sender](new this.keys_instance.command_packet_class("mort"));
      }
      
      public function trigger_map_play(param1:int = 0) : void
      {
         var _loc2_:* = new this.keys_instance.packet_out_class(4,9);
         _loc2_[this.keys_instance.packet_out_bytes].writeByte(param1);
         this.jaguar88(_loc2_);
      }
      
      public function play_map(param1:Event = null) : void
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         if(Boolean(this.keys_instance.move_class[this.keys_instance.move_free]) && !this.keys_instance.timer_class[this.keys_instance.timer_prop])
         {
            this.main_instance.stage.removeEventListener(Event.ENTER_FRAME,this.play_map);
            if(this.main_instance.self_record)
            {
               this.main_instance.moved = true;
            }
            if(!this.main_instance.nova92)
            {
               _loc3_ = this.main_instance.current_map_code;
               if(_loc3_ in this.main_instance.Keys.maps)
               {
                  _loc2_ = String(this.main_instance.Keys.maps[_loc3_]);
               }
            }
            else
            {
               _loc2_ = String(this.main_instance.current_map_data);
            }
            if(_loc2_)
            {
               this.blaze80 = JSONHelper.decode(_loc2_) as Array;
               this.cinder81 = -1;
               this.ember83 = new Object();
               this.playing = true;
               this.play_sequence();
            }
         }
      }
      
      public function play_sequence() : void
      {
         ++this.cinder81;
         if(this.cinder81 >= this.blaze80.length)
         {
            this.playing = false;
            return;
         }
         var _loc1_:Array = this.blaze80[this.cinder81];
         if(_loc1_[2] == undefined || this.cinder81 == 0)
         {
            _loc1_[2] = 1;
         }
         this.current_timeout = setTimeout(this.obelisk93,_loc1_[2],_loc1_[0],_loc1_[1]);
      }
      
      public function disable_auto_play() : void
      {
         this.playing = false;
         clearTimeout(this.current_timeout);
         this.current_timeout = -1;
         try
         {
            this.main_instance.stage.removeEventListener(Event.ENTER_FRAME,this.play_map);
         }
         catch(e:Error)
         {
         }
      }
      
      public function handle_edit_btn() : *
      {
         var _arg2:String = this.main_instance.current_map_code;
         var soft_map:* = this.main_instance.soft_list[_arg2];
         var map:String;
         if(soft_map)
         {
            map = soft_map;
         }
         else
         {
            map = this.main_instance.current_map_xml;
         }
         this.main_instance.Interface.romeo44(this.keys_instance.translate("ROB_pp"),function(param1:*):*
         {
            if(param1)
            {
               main_instance.execute_command("/editeur");
               main_instance.soft_mode_map = _arg2;
               main_instance.soft_mode_map_xml = map;
            }
         });
      }
      
      public function handle_save_soft_btn() : *
      {
         if(!this.main_instance.current_map_xml)
         {
            this.keys_instance.chat_class2[this.keys_instance.chat_message2]("<R>Please press validate this map! </R>");
            return;
         }
         this.save_soft(this.main_instance.soft_mode_map,this.main_instance.current_map_xml);
         this.jaguar88(this.frost84(String.fromCharCode(14) + String.fromCharCode(26) + String.fromCharCode(1) + "",true),true);
      }
      
      public function handle_del_soft_btn() : *
      {
         this.save_soft(this.main_instance.soft_mode_map);
      }
      
      public function save_soft(param1:String, param2:String = null) : void
      {
         var soft:Object;
         var loader:URLLoader;
         var request:URLRequest;
         var vars:URLVariables;
         var deleting:Boolean = false;
         param1 = param1.indexOf("@") < 0 ? "@" + param1 : param1;
         deleting = param2 == null;
         if(deleting && !(param1 in this.main_instance.soft_list))
         {
            return;
         }
         soft = {};
         soft[param1] = param2;
         loader = new URLLoader();
         loader.addEventListener(HTTPStatusEvent.HTTP_STATUS,function(param1:HTTPStatusEvent):*
         {
            var _loc2_:Boolean = false;
            if(param1.status == 204)
            {
               if(param2 == null)
               {
                  delete main_instance.soft_list[param1];
                  --keys_instance.soft_len;
                  _loc2_ = true;
               }
               else
               {
                  if(!(param1 in main_instance.soft_list))
                  {
                     ++keys_instance.soft_len;
                     _loc2_ = true;
                  }
                  main_instance.soft_list[param1] = param2;
               }
               if(main_instance.Interface)
               {
                  main_instance.Interface.update_soft_text();
               }
               keys_instance.chat_class2[keys_instance.chat_message2]("<VP>Soft mode: map " + param1 + (param2 == null ? " removed" : " added") + "</VP>");
               main_instance.Interface.del_soft_button[keys_instance.set_button_state](!deleting);
               main_instance.Interface.save_soft_button[keys_instance.set_button_state](deleting);
            }
            else
            {
               keys_instance.chat_class2[keys_instance.chat_message2]("<R>Soft mode: failed to " + (param2 == null ? "remove map " : "add map ") + param1 + "</R>");
               main_instance.Interface.save_soft_button[keys_instance.set_button_state](!deleting);
               main_instance.Interface.del_soft_button[keys_instance.set_button_state](deleting);
            }
         });
         request = new URLRequest(this.main_instance.host_url + "data?access_token=" + this.main_instance.token);
         vars = new URLVariables();
         vars.soft = JSONHelper.encode(soft);
         request.data = vars;
         request.method = URLRequestMethod.POST;
         loader.load(request);
      }
      
            public function get_body_coords(body:*):Object
      {
         if(!body) return null;
         try
         {
            if(this.keys_instance.body_get_position && (body[this.keys_instance.body_get_position] is Function))
            {
               var bPos:* = body[this.keys_instance.body_get_position]();
               if(bPos && (this.keys_instance.pos_x in bPos))
               {
                  return {
                     x: Number(bPos[this.keys_instance.pos_x]),
                     y: Number(bPos[this.keys_instance.pos_y])
                  };
               }
            }
         }
         catch(e1:Error) {}

         try
         {
            if(this.keys_instance.get_x_form && (body[this.keys_instance.get_x_form] is Function))
            {
               var xf:* = body[this.keys_instance.get_x_form]();
               if(xf)
               {
                  if(this.keys_instance.pos_x in xf)
                  {
                     return {
                        x: Number(xf[this.keys_instance.pos_x]),
                        y: Number(xf[this.keys_instance.pos_y])
                     };
                  }
                  if(("position" in xf) && xf.position && (this.keys_instance.pos_x in xf.position))
                  {
                     return {
                        x: Number(xf.position[this.keys_instance.pos_x]),
                        y: Number(xf.position[this.keys_instance.pos_y])
                     };
                  }
               }
            }
         }
         catch(e2:Error) {}

         return null;
      }

      public function save_movement() : void
      {
         var player:* = this.main_instance.tfm[this.keys_instance.player];
         var rec:Object = {};
         var _local8:* = null;
         if(!this.playing)
         {
            rec.mr = player[this.keys_instance.player_moving_right];
            rec.ml = player[this.keys_instance.player_moving_left];
             _local8 = player[this.keys_instance.player_physics];
             if(_local8)
             {
                var xform:* = (_local8[this.keys_instance.get_x_form] is Function) ? _local8[this.keys_instance.get_x_form]() : _local8[this.keys_instance.get_x_form];
                var vel:* = (_local8[this.keys_instance.get_linear_velocity] is Function) ? _local8[this.keys_instance.get_linear_velocity]() : _local8[this.keys_instance.get_linear_velocity];
                if(xform && xform.position)
                {
                   rec.x = int(xform.position[this.keys_instance.pos_x] * 100);
                   rec.y = int(xform.position[this.keys_instance.pos_y] * 100);
                }
                if(vel)
                {
                   rec.vx = int(vel[this.keys_instance.pos_x] * 100);
                   rec.vy = int(vel[this.keys_instance.pos_y] * 100);
                }
                if(this.keys_instance.friction_charge && this.keys_instance.friction_rate)
                {
                   rec.fc = int(_local8[this.keys_instance.friction_charge] * 100);
                   rec.fr = int(_local8[this.keys_instance.friction_rate] * 100);
                }
             }
            rec.jump = player[this.keys_instance.is_jumping];
            rec.frame = player[this.keys_instance.current_frame];
            if(this.main_instance.reverse_map)
            {
               rec.x = (this.main_instance.map_width / 30 - rec.x / 100) * 100;
               rec.vx = -rec.vx;
               if(Boolean(rec.mr) || Boolean(rec.ml))
               {
                  rec.mr = !rec.mr;
                  rec.ml = !rec.ml;
               }
            }
            this.main_instance.save_movement(rec,"walk");
         }
      }
      
      public function handle_rec_btn() : void
      {
      }
      
      public function handle_del_btn() : void
      {
         var _local2:URLLoader;
         var _local3:URLRequest;
         var _local4:URLVariables;
      }
      
      public function handle_save_btn() : void
      {
         var _local2:URLLoader;
         var _local3:URLRequest;
         var _local4:URLVariables;
         var _local5:ByteArray;
      }
      
      public function handle_preview_btn() : void
      {
      }
      
      public function format_movement_record(param1:Object) : *
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeObject(param1);
         _loc2_.position = 0;
         return _loc2_.readObject();
      }
      
      public function send_emoji_packet(param1:int = -1) : void
      {
         var _loc2_:* = new this.keys_instance.packet_out_class(8,5);
         _loc2_[this.keys_instance.packet_out_bytes].writeShort(param1 == -1 ? this.main_instance.selected_emoji : param1);
         this.jaguar88(_loc2_);
         var p:ByteArray = new ByteArray();
         p.writeInt(this.main_instance.tfm[this.keys_instance.player][this.keys_instance.player_id]);
         p.writeShort(param1 == -1 ? this.main_instance.selected_emoji : param1);
         this.keys_instance.packet_handler_class[this.keys_instance.packet_handler](this.parse_packet(8,5,p));
      }
      
      public function send_emote(param1:int = 0, param2:String = "") : void
      {
         var p:ByteArray = new ByteArray();
         p.writeInt(this.main_instance.tfm[this.keys_instance.player][this.keys_instance.player_id]);
         p.writeByte(param1);
         if(param1 == 10)
         {
            p.writeUTF(param2);
         }
         p.writeBoolean(param1 > 10);
         this.keys_instance.packet_handler_class[this.keys_instance.packet_handler](this.parse_packet(8,1,p));
         var _loc3_:* = new this.keys_instance.packet_out_class(8,1);
         _loc3_[this.keys_instance.packet_out_bytes].writeByte(param1);
         _loc3_[this.keys_instance.packet_out_bytes].writeInt(0);
         if(param1 == 10)
         {
            _loc3_[this.keys_instance.packet_out_bytes].writeUTF(param2);
         }
         this.jaguar88(_loc3_);
      }
      
      public function equip_item(param1:uint, param2:Boolean) : void
      {
         if(this.main_instance.french_layout)
         {
            if(param1 == Keyboard.A)
            {
               param1 = uint(Keyboard.Q);
            }
            if(param1 == Keyboard.W)
            {
               param1 = uint(Keyboard.Z);
            }
         }
         var _loc3_:* = this.ember83[param1] == true;
         if(param2 && !_loc3_)
         {
            this.ember83[param1] = true;
            this.raven96(param1,true);
         }
         else if(!param2 && _loc3_)
         {
            this.ember83[param1] = false;
            this.raven96(param1,false);
         }
      }
      
      public function toggle_title(param1:uint, param2:Boolean) : void
      {
         var _loc3_:KeyboardEvent = null;
         if(param2)
         {
            _loc3_ = new KeyboardEvent(KeyboardEvent.KEY_DOWN,true,false,0,param1,4);
         }
         else
         {
            _loc3_ = new KeyboardEvent(KeyboardEvent.KEY_UP,true,false,0,param1,4);
         }
         this.main_instance.tfm.dispatchEvent(_loc3_);
      }
      
      public function obelisk93(param1:*, param2:String) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc8_:Object = null;
         var _loc5_:*;
         if((_loc5_ = this.main_instance.tfm[this.keys_instance.player]) && this.playing)
         {
            if(param2 == "walk")
            {
               _loc6_ = Boolean(_loc5_[this.keys_instance.player_moving_right]);
               _loc7_ = Boolean(_loc5_[this.keys_instance.player_moving_left]);
               _loc8_ = this.pulse94(param1);
               if(this.main_instance.reverse_map)
               {
                  _loc8_["x"] = (this.main_instance.map_width / 30 - _loc8_["x"] / 100) * 100;
                  _loc8_["vx"] = -_loc8_["vx"];
                  if(Boolean(_loc8_["mr"]) || Boolean(_loc8_["ml"]))
                  {
                     _loc8_["mr"] = !_loc8_["mr"];
                     _loc8_["ml"] = !_loc8_["ml"];
                  }
               }
                this.save_position_data(_loc8_);
                if(_loc8_["jump"])
                {
                   if(!_loc5_[this.keys_instance.is_jumping])
                   {
                      this.quest95(Keyboard.W,true);
                      this.pressed_jump = true;
                   }
                   _loc5_[this.keys_instance.jump](true,_loc8_["frame"]);
                }
                else
                {
                   if(this.pressed_jump)
                   {
                      this.quest95(Keyboard.W,false);
                      this.pressed_jump = false;
                   }
                   _loc5_[this.keys_instance.jump](false);
                }
                if(_loc8_["mr"])
                {
                   if(!_loc6_)
                   {
                      this.quest95(Keyboard.D,_loc8_["mr"]);
                   }
                   if(_loc7_ && !_loc8_["ml"])
                   {
                      this.quest95(Keyboard.A,_loc8_["ml"]);
                   }
                }
                else if(_loc8_["ml"])
                {
                   if(!_loc7_)
                   {
                      this.quest95(Keyboard.A,_loc8_["ml"]);
                   }
                   if(_loc6_ && !_loc8_["mr"])
                   {
                      this.quest95(Keyboard.D,_loc8_["mr"]);
                   }
                }
                else if(_loc6_ || _loc7_)
                {
                   if(_loc6_)
                   {
                      this.quest95(Keyboard.D,_loc8_["mr"]);
                   }
                   else
                   {
                      this.quest95(Keyboard.A,_loc8_["ml"]);
                   }
                }
                _loc5_[this.keys_instance.player_moving_right] = Boolean(_loc8_["mr"]);
                _loc5_[this.keys_instance.player_moving_left] = Boolean(_loc8_["ml"]);
                var _local_21:* = _loc5_[this.keys_instance.player_physics];
                if(_local_21 && this.keys_instance.get_linear_velocity && _local_21[this.keys_instance.get_linear_velocity])
                {
                   try {
                      var vel:* = (_local_21[this.keys_instance.get_linear_velocity] is Function) ? _local_21[this.keys_instance.get_linear_velocity]() : _local_21[this.keys_instance.get_linear_velocity];
                      if(vel)
                      {
                         var rawVx:Number = Number(_loc8_["vx"]);
                         if(rawVx > 32767) rawVx -= 65536;
                         vel[this.keys_instance.pos_x] = rawVx / 100;

                         var rawVy:Number = Number(_loc8_["vy"]);
                         if(rawVy > 32767) rawVy -= 65536;
                         vel[this.keys_instance.pos_y] = rawVy / 100;
                      }
                      if(_loc8_["fr"] && this.keys_instance.friction_charge && this.keys_instance.friction_rate)
                      {
                         var rawFc:Number = Number(_loc8_["fc"]);
                         if(rawFc > 32767) rawFc -= 65536;
                         _local_21[this.keys_instance.friction_charge] = rawFc / 100;

                         var rawFr:Number = Number(_loc8_["fr"]);
                         if(rawFr > 32767) rawFr -= 65536;
                         _local_21[this.keys_instance.friction_rate] = rawFr / 100;
                      }
                   } catch(e:Error) {}
                }
                if(this.keys_instance.packets_class && this.keys_instance.move_player_packet)
                {
                   try {
                      this.jaguar88(this.keys_instance.packets_class[this.keys_instance.move_player_packet](_loc5_,0));
                   } catch(e:Error) {}
                }
            }
            else if(param2 == "info")
            {
               var p:* = new this.keys_instance.packet_out_class(26,28);
               p[this.keys_instance.packet_out_bytes].writeShort(param1);
               this.jaguar88(p);
               this.jaguar88(p,true);
            }
            else if(param2 == "crouch" || param2 == "duck")
            {
               this.quest95(Keyboard.S,param1 != 0);
            }
            else if(param2 == "cheese")
            {
               this.glacier85();
               _loc5_[this.keys_instance.player_cheese] = true;
               this.main_instance.player_has_cheese = true;
            }
            else if(param2 == "hole")
            {
            }
            this.play_sequence();
         }
      }
      
      public function instant_win_routine() : void
      {
         var _loc1_:* = new this.keys_instance.packet_out_class(4,5);
         _loc1_[this.keys_instance.packet_out_bytes].writeInt(this.main_instance.current_round_code);
         _loc1_[this.keys_instance.packet_out_bytes].writeByte(0);
         this.jaguar88(_loc1_);
      }
      
      public function player_death() : void
      {
         this.main_instance.tfm[this.keys_instance.player][this.keys_instance.player_moving_right] = true;
         this.kinetic89(400,200,0,4,4);
         this.storm97();
      }
      
      public function player_move() : void
      {
         this.main_instance.tfm[this.keys_instance.player][this.keys_instance.player_moving_right] = true;
         var _loc1_:* = this.main_instance.tfm[this.keys_instance.player];
         _loc1_[this.keys_instance.animation_course](true);
      }
      
      public function save_position_data(param1:Object) : void
      {
         var _loc3_:ByteArray = new ByteArray();
         var _loc4_:Object = this.main_instance.tfm[this.keys_instance.player];
         if(!_loc4_) return;

         // Broadcast legitimate (149, 26) movement packet to server
         this.writeEncoded(_loc3_, this.main_instance.current_round_code);
         _loc3_.writeBoolean(param1["mr"]);
         _loc3_.writeBoolean(param1["ml"]);
         this.writeEncoded(_loc3_, param1["x"]);
         this.writeEncoded(_loc3_, param1["y"]);
         this.writeEncoded(_loc3_, param1["vx"]);
         this.writeEncoded(_loc3_, param1["vy"]);
         this.writeEncoded(_loc3_, param1["fc"]);
         this.writeEncoded(_loc3_, param1["fr"] / 10);
         _loc3_.writeBoolean(param1["jump"]);
         this.writeEncoded(_loc3_, param1["frame"]);
         this.writeEncoded(_loc3_, 0);
         _loc3_.position = 0;

         var _loc5_:* = new this.keys_instance.packet_out_class(149, 26);
         _loc5_[this.keys_instance.packet_out_bytes].writeBytes(_loc3_);
         _loc5_[this.keys_instance.cipher] = true;
         this.jaguar88(_loc5_);
      }
      
      public function send_mouse_movement() : void
      {
         var _loc1_:* = new this.keys_instance.packet_out_class(5,18);
         var _loc2_:* = this.keys_instance.map_class[this.keys_instance.map_instance][this.keys_instance.obj_container][this.keys_instance.hole_list];
         _loc1_[this.keys_instance.packet_out_bytes].writeByte(_loc2_[0]);
         _loc1_[this.keys_instance.packet_out_bytes].writeInt(this.main_instance.current_round_code);
         _loc1_[this.keys_instance.packet_out_bytes].writeInt(this.main_instance.ultra99);
         _loc1_[this.keys_instance.packet_out_bytes].writeShort(15);
         _loc1_[this.keys_instance.packet_out_bytes].writeShort(_loc2_[1]);
         _loc1_[this.keys_instance.packet_out_bytes].writeShort(_loc2_[2]);
         this.jaguar88(_loc1_);
      }
      
      public function send_player_crouch() : void
      {
         var _loc1_:* = new this.keys_instance.packet_out_class(5,19);
         _loc1_[this.keys_instance.packet_out_bytes].writeInt(this.main_instance.current_round_code);
         _loc1_[this.keys_instance.packet_out_bytes].writeShort(this.keys_instance.map_class[this.keys_instance.map_instance][this.keys_instance.clip_fromage].x);
         _loc1_[this.keys_instance.packet_out_bytes].writeShort(this.keys_instance.map_class[this.keys_instance.map_instance][this.keys_instance.clip_fromage].y);
         _loc1_[this.keys_instance.packet_out_bytes].writeByte(0);
         _loc1_[this.keys_instance.packet_out_bytes].writeByte(this.main_instance.tfm[this.keys_instance.player][this.keys_instance.player_id2]);
         _loc1_[this.keys_instance.packet_out_bytes].writeShort(15);
         this.jaguar88(_loc1_);
      }
      
      public function save_config() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:URLLoader = null;
         var _loc3_:URLRequest = null;
         var _loc4_:URLVariables = null;
         var _loc5_:Object = null;
         if(this.main_instance.Interface && this.main_instance.Interface.menu && this.main_instance.Interface.menu.config_button)
         {
            this.main_instance.Interface.menu.config_button[this.keys_instance.set_button_state](false);
         }
         var _loc6_:Object = {
            ("menu_x"):this.main_instance.Interface.menu.menu_x,
            ("menu_y"):this.main_instance.Interface.menu.menu_y,
            ("window_align"):(this.main_instance.Interface ? this.main_instance.Interface.window_align_index : 0),
            "custom_title":this.main_instance.custom_title,
            "bought_items":(this.main_instance.bought_items ? this.main_instance.bought_items.join(",") : ""),
            "player_look":this.main_instance.player_look
         };
         for(_loc1_ in this.main_instance.Interface.menu.keys)
         {
            if((_loc5_ = this.main_instance.Interface.menu.keys[_loc1_]).ui)
            {
               _loc5_.state = _loc5_.ui[this.keys_instance.is_selected];
            }
            if(_loc5_.ui_input)
            {
               _loc5_.value = _loc5_.ui_input[this.keys_instance.text_field].text;
            }
            _loc6_[_loc1_] = {
               ("shortcut"):this.xenon76(_loc5_.shortcut),
               ("state"):_loc5_.state,
               "value":_loc5_.value,
               ("list"):"list" in _loc5_
            };
         }

         // Save to local Flash SharedObject immediately
         try
         {
            if(this.main_instance && this.main_instance.tfmdisney)
            {
               this.main_instance.tfmdisney.data.config = _loc6_;
               this.main_instance.tfmdisney.flush();
            }
         }
         catch(eSO:Error) {}

          try
          {
             _loc2_ = new URLLoader();
             _loc2_.addEventListener(Event.COMPLETE,this.viper100);
             _loc2_.addEventListener(IOErrorEvent.IO_ERROR,function(eIO:IOErrorEvent):void
             {
                try
                {
                   if(main_instance && main_instance.Interface && main_instance.Interface.menu && main_instance.Interface.menu.config_button && keys_instance && keys_instance.set_button_state)
                   {
                      if(main_instance.Interface.menu.config_button[keys_instance.set_button_state] is Function)
                      {
                         main_instance.Interface.menu.config_button[keys_instance.set_button_state](true);
                      }
                   }
                }
                catch(eBtn:Error) {}

                try
                {
                   var msgErr:String = "<VP>" + (keys_instance ? keys_instance.translate("SVB_D") : "Config saved") + " (Local)</VP>";
                   if(keys_instance && keys_instance.chat_class2 && keys_instance.chat_message2)
                   {
                      keys_instance.chat_class2[keys_instance.chat_message2](msgErr);
                   }
                   else if(main_instance && main_instance.tfm && keys_instance && keys_instance.chat_message && (main_instance.tfm[keys_instance.chat_message] is Function))
                   {
                      main_instance.tfm[keys_instance.chat_message](msgErr);
                   }
                }
                catch(eMsg:Error) {}
             });
             _loc3_ = new URLRequest(this.main_instance.host_url + "data?access_token=" + this.main_instance.token);
             (_loc4_ = new URLVariables()).config = JSONHelper.encode(_loc6_);
             _loc3_.data = _loc4_;
             _loc3_.method = URLRequestMethod.POST;
             _loc2_.load(_loc3_);
          }
          catch(eReq:Error)
          {
             try
             {
                if(this.main_instance && this.main_instance.Interface && this.main_instance.Interface.menu && this.main_instance.Interface.menu.config_button && this.keys_instance && this.keys_instance.set_button_state)
                {
                   if(this.main_instance.Interface.menu.config_button[this.keys_instance.set_button_state] is Function)
                   {
                      this.main_instance.Interface.menu.config_button[this.keys_instance.set_button_state](true);
                   }
                }
             }
             catch(eBtn2:Error) {}
          }
       }
       
       public function on_config_saved(param1:Event) : void
       {
          try
          {
             if(this.main_instance && this.main_instance.Interface && this.main_instance.Interface.menu && this.main_instance.Interface.menu.config_button && this.keys_instance && this.keys_instance.set_button_state)
             {
                try
                {
                   if(this.main_instance.Interface.menu.config_button[this.keys_instance.set_button_state] is Function)
                   {
                      this.main_instance.Interface.menu.config_button[this.keys_instance.set_button_state](true);
                   }
                }
                catch(eBtn:Error) {}
             }

             var msgOk:String = "<VP>" + (this.keys_instance ? this.keys_instance.translate("SVB_D") : "Config saved") + "</VP>";
             if(this.keys_instance && this.keys_instance.chat_class2 && this.keys_instance.chat_message2)
             {
                try
                {
                   this.keys_instance.chat_class2[this.keys_instance.chat_message2](msgOk);
                }
                catch(eC2:Error) {}
             }
             else if(this.main_instance && this.main_instance.tfm && this.keys_instance && this.keys_instance.chat_message)
             {
                try
                {
                   if(this.main_instance.tfm[this.keys_instance.chat_message] is Function)
                   {
                      this.main_instance.tfm[this.keys_instance.chat_message](msgOk);
                   }
                }
                catch(eTfm:Error) {}
             }
          }
          catch(eAll:Error) {}
       }
      
      public function trim(param1:String) : String
      {
         if(!param1)
         {
            return undefined;
         }
         return param1.replace(new RegExp("^\\s*|\\s*$","gim"),"");
      }
      
      public function get_map_width(param1:String) : uint
      {
         var _loc2_:Array = param1.match(new RegExp("<C><P(.*?)L=\"(\\d+)\"(.*?)\\/><Z>"));
         if(Boolean(_loc2_) && Boolean(_loc2_[2]))
         {
            return _loc2_[2];
         }
         return 800;
      }
   }
}

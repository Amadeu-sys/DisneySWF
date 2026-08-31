package disney.core
{
   import com.adobe.serialization.json.*;
   import com.hurlant.util.*;
   import disney.managers.*;
   import fi.joniaromaa.adobeair.discordrpc.*;
   import flash.display.*;
   import flash.events.*;
   import flash.external.*;
   import flash.net.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.geom.*;
   import flash.utils.*;
   
   public dynamic class MainClient extends Sprite
   {
      
      public static var instance:MainClient;
      
      public var GroundEditorManager:*;
      
      public var tfmdisney:SharedObject;
      
      public var tfm:Object;
      
      public var last_bulle_socket_instance:Object;
      
      public var last_main_socket_instance:Object;
      
      public var whisper101:Object;
      
      public var roomTimers:Object;
      
      public var soft_list:Object;
      
      public var bought_items:Array;
      
      public var roomList:Array;
      
      public var record_movements:Array;
      
      public var maps_allowed:Boolean = false;
      
      public var utopia73:Boolean = false;
      
      public var macro:Boolean = false;
      
      public var xeno102:Boolean = true;
      
      public var read_data:Boolean = false;
      
      public var need_to_crypt:Boolean = false;
      
      public var replace_wood:Boolean = false;
      
      public var slipery_ice:Boolean = false;
      
      public var tramp_force:Boolean = false;
      
      public var change_jump_delay:Boolean = false;
      
      public var change_jump_speed:Boolean = false;
      
      public var no_gravity:Boolean = false;
      
      public var fall_back_faster:Boolean = false;
      
      public var leve_enabled:Boolean = false;
      
      public var disable_nightmode:Boolean = false;
      
      public var force_dodue:Boolean = false;
      
      public var custom_background:Boolean = false;
      
      public var change_jump_delay2:Boolean = false;
      
      public var custom_shop:Boolean = false;
      
      public var all_titles:Boolean = false;
      
      public var chat_opacity_enabled:Boolean = false;
      
      public var chat_bg_opacity_val:int = 20;
      
      public var half_friction_chocolate:Boolean = false;
      
      public var double_friction_chocolate:Boolean = false;
      
      public var french_layout:Boolean = false;
      
      public var robot:Boolean = false;
      
      public var soft_mode:Boolean = false;
      
      public var increase_speed:Boolean = false;
      
      public var custom_ground_frictions:Object = {
          "0": 0.3, "1": 0.0, "2": 0.0, "3": 0.0, "4": 20.0,
          "5": 0.3, "6": 0.3, "7": 0.1, "8": 0.3, "9": 0.0,
          "10": 0.3, "11": 0.05, "12": 0.3, "13": 0.3,
          "17": 0.3, "18": 0.3, "19": 0.3, "20": 0.1, "21": 0.0
       };
      
      public var custom_friction_enabled:Boolean = false;
      
      public var needs_friction_reset:int = 0;
      
      public function reset_ground_frictions() : void
      {
         this.custom_friction_enabled = false;
         this.needs_friction_reset = 60;
         this.custom_ground_frictions = {
             "0": 0.3, "1": 0.0, "2": 0.0, "3": 0.0, "4": 20.0,
             "5": 0.3, "6": 0.3, "7": 0.1, "8": 0.3, "9": 0.0,
             "10": 0.3, "11": 0.05, "12": 0.3, "13": 0.3,
             "17": 0.3, "18": 0.3, "19": 0.3, "20": 0.1, "21": 0.0
          };
      }
      
      public function set_all_grounds_friction(val:Number) : void
      {
         this.needs_friction_reset = 0;
         this.custom_friction_enabled = true;
         for(var k:String in this.custom_ground_frictions)
         {
            this.custom_ground_frictions[k] = val;
         }
      }
      
      public function debug_log(msg:String, level:String = "DEBUG") : void
      {
         try
         {
            var req:URLRequest = new URLRequest("http://127.0.0.1:8091/api/log");
            req.method = URLRequestMethod.POST;
            req.contentType = "application/json";
            req.data = JSONHelper.encode({
               "message": msg,
               "level": level
            });
            var ldr:URLLoader = new URLLoader();
            ldr.load(req);
         }
         catch(e:Error) {}
      }
      
      public function get_player_object() : *
      {
         try
         {
            if (this.tfm && this.Keys && this.Keys.player && this.tfm[this.Keys.player] != null)
            {
               return this.tfm[this.Keys.player];
            }
            if (this.Keys && this.Keys.chat_class && this.Keys.chat_instance && this.Keys.player)
            {
               var ci:* = this.Keys.chat_class[this.Keys.chat_instance];
               if (ci && ci[this.Keys.player] != null)
               {
                  return ci[this.Keys.player];
               }
            }
         }
         catch(e:Error) {}
         return null;
      }
      
      public var nova92:Boolean = false;
      
      public var recording:Boolean = false;
      
      public var vortex74:Boolean = false;
      
      public var yonder103:Boolean = false;
      
      public var zephyr104:Boolean = false;
      
      public var reduce_mass_legit:Boolean = false;
      
      public var player_has_cheese:Boolean = false;
      
      public var insta_win:Boolean = false;
      
      public var insta_death2:Boolean = false;
      
      public var insta_move:Boolean = false;
      
      public var self_record:Boolean = false;
      
      public var drake82:Boolean;
      
      public var alpha105:Boolean;
      
      public var last_moving_left:Boolean;
      
      public var last_moving_right:Boolean;
      
      public var custom_rpc:Boolean;
      
      public var robot_alert:Boolean;
      
      public var change_room_ht:Boolean;
      
      public var moved:Boolean;
      
      public var bravo106:int;
      
      public var yacht77:int = 0;
      
      public var charlie107:int = 0;
      
      public var data_id:int = 0;
      
      public var data_len:int = 0;
      
      public var data_offset:int = 0;
      
      public var delta108:int = 0;
      
      public var echo109:int = 255;
      
      public var macro_speed:int = 1;
      
      public var foxtrot110:int;
      
      public var frame:int = 0;
      
      public var selected_emoji:int = 0;
      
      public var selected_emote:int = 0;
      
      public var custom_title:int = 0;
      
      public var gamma111:int = 0;
      
      public var ultra99:int;
      
      public var hotel112:int = 0;
      
      public var india113:int = 0;
      
      public var last_speed_jump:Number = 0;
      
      public var insta_win_timeout:uint;
      
      public var insta_move_timeout:uint;
      
      public var insta_death_timeout:uint;
      
      public var socket_data:ByteArray;
      
      public var x_ray50:String;
      
      public var premium_level:String;
      
      public var soft_mode_map:String;
      
      public var soft_mode_map_xml:String;
      
      public var token:String;
      
      public var flash_token:String;
      
      public var juliet114:String;
      
      public var host_url:String;
      
      public var kilo115:String = "78583a";
      
      public var disney_username:String = "Unknown";
      
      public var player_look:String = "1;0,0,0,0,0,0,0,0,0,0,0";
      
      public var player_name:String;
      
      public var current_map_code:String;
      
      public var lima116:Loader;
      
      private var mike117:TextField;
      
      public var yankee51:TextField;
      
      private var logoLoader:Loader;
      
      public var apollo53:Sprite;
      
      public var november118:*;
      
      private var oscar119:Sprite;
      
      public var Keys:*;
      
      public var InputManager:*;
      
      public var Interface:*;
      
      public var custom_background_id:* = -1;
      
      public var papa120:*;
      
      public var quebec121:*;
      
      private var romeo122:Boolean = false;
      
   
      public function sierra123():void { this.init_login_screen(); }
      public function uniform125(e:Event):void { this.on_login_click(e); }
      public function eagle57():void { this.start_game_loader(); }
      public function victor126(e:ProgressEvent):void { this.on_game_swf_progress(e); }
      public function whiskey127(e:Event):void { this.on_game_swf_loaded(e); }
      public function dynamo134(e:TimerEvent):void { this.on_discord_update_timer(e); }
      public function eagle135(e:Event):void { this.on_login_screen_ready(e); }
      public function falcon136(p:* = null):void { this.init_game_classes(p); }
      public function hawk138(b:Boolean = false):Number { return this.get_cheese_angle(b); }
      public function infinity139(s:String):String { return this.read_map_code(s); }
      public function x_ray128(s:String = "main"):* { return this.get_socket(s); }
      public function yankee129(s:String = "main", p:* = null):void { this.set_socket(s, p); }
      public function krypton141(e:ProgressEvent = null, b:Boolean = false, s:String = null):void { this.process_socket_bytes(e, b, s); }
      public function apollo131(e:Event):void { this.on_main_socket_connect(e); }
      public function beacon132(e:Event):void { this.on_bulle_socket_connect(e); }
      public function maverick143(e:Event, f1:Function, f2:Function):void { this.on_socket_close(e, f1, f2); }
      public function neptune144():void { this.physics_frame_loop(); }
      public function orion145(t:int):void { this.on_shaman_spawn_object(t); }
      public function phoenix146():* { return this.anti_gravity_update(); }
      public function jupiter140(b:ByteArray, s:String):* { return this.handle_clientbound_packet(b, s); }
      public function lightning142(b:ByteArray, s:String):void { this.handle_serverbound_packet(b, s); }
      public function shadow149():void { this.check_shaman_radius(); }
      public function wraith75():void { this.delete_active_map_record(); }
      public function ranger148(p:*):void { this.show_map_preview(p); }
      public function quasar147(p1:*, p2:*):* { return this.check_collision_distance(p1, p2); }
      public function cascade133(p1:int = 0, p2:uint = 87):void { this.simulate_player_key(p1, p2); }
      public function tiger150(a:Array, s:String):Array { return this.sort_map_records(a, s); }
      public function whiskey49(s:String):void { this.send_chat_message(s); }

   public function MainClient()
      {
         this.roomTimers = new Object();
         this.bought_items = new Array();
         this.socket_data = new ByteArray();
         super();
         instance = this;
         this.host_url = "http://127.0.0.1:8091/";
          try
          {
             Security.allowDomain("*");
             Security.allowInsecureDomain("*");
             Security.loadPolicyFile(this.host_url + "crossdomain.xml");
          }
          catch(error:Error)
          {
          }
          try
          {
             this.november118 = new DiscordRpc();
             this.november118.init("1248254278749917216");
          }
          catch(e:Error)
          {
          }
         this.Keys = new disney.core.Keys();
         this.sierra123();
         this.tfmdisney = SharedObject.getLocal("tfmdisney");
         this.flash_token = Base64.encode(Capabilities.serverString);
         var stageParams:Object = null;
         try {
            if (stage && stage.loaderInfo && stage.loaderInfo.parameters) {
               stageParams = stage.loaderInfo.parameters;
            }
         } catch(e:Error) {}
         var pToken:String = (stageParams && stageParams["access_token"]) ? String(stageParams["access_token"]) : "";
         var sToken:String = (this.tfmdisney && this.tfmdisney.data && this.tfmdisney.data.token) ? String(this.tfmdisney.data.token) : "";
         this.token = pToken || sToken || "ABC-DEF-GHI";
          try
          {
             if (ApplicationDomain.currentDomain.hasDefinition("FRESteamWorks"))
             {
                var steamClass:* = ApplicationDomain.currentDomain.getDefinition("FRESteamWorks");
                this.quebec121 = new steamClass();
                this.romeo122 = this.quebec121.init();
             }
          }
          catch(ERREUR:Error)
          {
          }
         this.yankee51.text = this.Keys.translate("LO1").replace("{}","Keys");
         this.Keys.loader();
         this.InputManager = new disney.core.InputManager();
         this.PacketManager = new disney.core.PacketManager();
         this.GroundEditorManager = new disney.managers.GroundEditorManager(this);
         try { if (ApplicationDomain.currentDomain.hasDefinition("flash.desktop.NativeApplication")) { var naClass:* = ApplicationDomain.currentDomain.getDefinition("flash.desktop.NativeApplication"); naClass.nativeApplication.addEventListener("exiting", this.tango124); } } catch(e:Error) {}
      }
      
      public function set_status(param1:String, param2:Number, param3:Number) : void
      {
         this.november118.updatePresence("Room: " + param1,"",Math.floor(new Date().time / 1000),Math.floor(new Date().time / 1000) + param2,"logo","DisneyClient","tfm","Playing Transformice","ae488379-351d-4a4f-ad32-2b9b01c91657",param3,10000,"","");
      }
      
      public function disable_status() : void
      {
         this.november118.updatePresence("","",0,0,"","","","","",0,0,"","");
      }
      
      public function init_login_screen() : void
      {
         this.oscar119 = new Sprite();
         addChild(this.oscar119);
         
         this.yankee51 = new TextField();
         this.yankee51.autoSize = TextFieldAutoSize.CENTER;
         this.yankee51.defaultTextFormat = new TextFormat("Arial", 20, 0xFFFFFF);
         this.yankee51.text = "Loading...";
         this.yankee51.x = 250;
         this.yankee51.y = 350;
         
         this.apollo53 = new Sprite();
         this.apollo53.graphics.beginFill(0x0078D7);
         this.apollo53.graphics.drawRoundRect(0, 0, 300, 6, 3);
         this.apollo53.graphics.endFill();
         this.apollo53.x = 250;
         this.apollo53.y = 320;
         this.apollo53.scaleX = 0.1;
         
         this.oscar119.addChild(this.apollo53);
         this.oscar119.addChild(this.yankee51);
      }
      
      public function start_game_loader() : void
      {
         this.bravo106 = 0;
         var _loc1_:* = new URLLoader();
         _loc1_.dataFormat = "binary";
         _loc1_.addEventListener(ProgressEvent.PROGRESS,this.victor126);
         _loc1_.addEventListener(Event.COMPLETE,this.swf_loaded2);
         _loc1_.addEventListener(IOErrorEvent.IO_ERROR, function(e:IOErrorEvent):void {
            whiskey49("LO8");
         });
         this.yankee51.text = this.Keys.translate("LO3");
         this.apollo53.scaleX = 0.4;
         _loc1_.load(new URLRequest(this.host_url + "transformice?d=" + new Date().time + "&swf"));
      }
      
      public function on_game_swf_progress(param1:ProgressEvent) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:* = param1.bytesLoaded;
         if(_loc3_ > this.bravo106)
         {
            this.bravo106 = _loc3_;
         }
         var _loc4_:* = param1.bytesTotal;
         var _loc5_:* = Number(this.bravo106 / _loc4_);
         if(Number(this.bravo106 / _loc4_) > 1)
         {
            _loc5_ = 1;
         }
         this.apollo53.scaleX = _loc5_;
      }
      
      public function on_game_swf_loaded(param1:Event) : void
      {
         try {
            if(this.leve_enabled && this.stage && this.stage.frameRate < 500)
            {
               try { this.stage.frameRate = 1000; } catch(eFR:Error) {}
            }
            var _loc3_:* = undefined;
            if(Boolean(this.Keys.socket_class[this.Keys.main_socket_instance]) || Boolean(this.Keys.socket_class[this.Keys.bulle_socket_instance]))
            {
                var mainSock:* = this.x_ray128("main");
                if(mainSock && this.Keys.socket_class && this.Keys.socket_class[this.Keys.main_socket_instance] != this.last_main_socket_instance)
                {
                   this.debug_log("[SOCKET] Found new main_socket instance! Hooking listeners...", "INFO");
                   if(this.Keys.event_socket_data)
                   {
                      var origMainHandler:* = this.Keys.socket_class[this.Keys.main_socket_instance][this.Keys.event_socket_data];
                      if(origMainHandler != null)
                      {
                         mainSock.removeEventListener(ProgressEvent.SOCKET_DATA, origMainHandler);
                      }
                   }
                   this.whisper101 = mainSock;
                   mainSock.addEventListener(ProgressEvent.SOCKET_DATA, this.main_socket_data);
                   mainSock.addEventListener(Event.CLOSE, this.apollo131);
                   this.last_main_socket_instance = this.Keys.socket_class[this.Keys.main_socket_instance];
                   this.debug_log("[SOCKET] Successfully attached main socket listeners!", "SUCCESS");
                }
                var bulleSock:* = this.x_ray128("bulle");
                if(bulleSock && this.Keys.socket_class && this.Keys.socket_class[this.Keys.bulle_socket_instance] != this.last_bulle_socket_instance)
                {
                   this.debug_log("[SOCKET] Found new bulle_socket instance! Hooking listeners...", "INFO");
                   if(this.Keys.event_socket_data)
                   {
                      var origBulleHandler:* = this.Keys.socket_class[this.Keys.bulle_socket_instance][this.Keys.event_socket_data];
                      if(origBulleHandler != null)
                      {
                         bulleSock.removeEventListener(ProgressEvent.SOCKET_DATA, origBulleHandler);
                      }
                   }
                   bulleSock.addEventListener(ProgressEvent.SOCKET_DATA, this.bulle_socket_data);
                   bulleSock.addEventListener(Event.CLOSE, this.beacon132);
                   this.last_bulle_socket_instance = this.Keys.socket_class[this.Keys.bulle_socket_instance];
                   this.debug_log("[SOCKET] Successfully hooked bulle socket listeners!", "SUCCESS");
                }
            }
          if(this.Keys.checker_class)
         {
            if(this.Keys.frame_loop_class)
            {
               this.Keys.frame_loop_class[this.Keys.new_check] = getTimer();
            }
            this.Keys.checker_class[this.Keys.check_pos] = false;
            try
            {
               this.Keys.checker_class[this.Keys.check_id] = 0;
               this.Keys.checker_class[this.Keys.check_timestamp] = -666;
               if(this.Keys.checker_class[this.Keys.check_timer] != null)
               {
                  if((this.Keys.checker_class[this.Keys.check_timer] as Timer).running)
                  {
                     this.Keys.checker_class[this.Keys.check_timer].stop();
                     this.Keys.checker_class[this.Keys.check_timer] = null;
                  }
               }
            }
            catch(error:Error)
            {
            }
         }
         var _loc2_:* = this.get_player_object();
         if(_loc2_)
         {
            if((this.recording || this.self_record) && !this.nova92 && this.moved && !this.PacketManager.playing)
            {
               if(_loc2_[this.Keys.is_dead])
               {
                  this.frame = 0;
               }
                else if(Boolean(this.Keys.move_class[this.Keys.move_free]) && !this.Keys.timer_class[this.Keys.timer_prop])
                {
                   var isMovingState:Boolean = Boolean(_loc2_[this.Keys.player_moving_left] || _loc2_[this.Keys.player_moving_right] || _loc2_[this.Keys.is_jumping]);
                   if(_loc2_[this.Keys.player_moving_left] != this.last_moving_left || _loc2_[this.Keys.player_moving_right] != this.last_moving_right || _loc2_[this.Keys.is_jumping] != this.alpha105 || this.frame != _loc2_[this.Keys.current_frame] || (isMovingState && getTimer() - this.gamma111 >= 100))
                   {
                      this.PacketManager.save_movement();
                   }
                  if(this.drake82 != _loc2_[this.Keys.is_down])
                  {
                     this.save_movement(Number(_loc2_[this.Keys.is_down]),"crouch");
                  }
                  this.drake82 = _loc2_[this.Keys.is_down];
                  this.alpha105 = _loc2_[this.Keys.is_jumping];
                  this.last_moving_left = _loc2_[this.Keys.player_moving_left];
                  this.last_moving_right = _loc2_[this.Keys.player_moving_right];
                  this.frame = _loc2_[this.Keys.current_frame];
               }
            }
            if(Boolean(_loc2_[this.Keys.player_cheese]) && !this.player_has_cheese)
            {
               this.player_has_cheese = true;
               if((this.recording || this.self_record) && !this.nova92)
               {
                  this.save_movement(0,"cheese");
               }
            }
             if(!this.PacketManager.playing)
             {
                if(_loc2_ && this.Keys.jump_timestamp)
                {
                   try {
                      if(this.change_jump_delay && _loc2_[this.Keys.jump_timestamp] != 0)
                      {
                         _loc2_[this.Keys.jump_timestamp] = 0;
                      }
                      if(this.change_jump_delay2 && _loc2_[this.Keys.jump_timestamp] != this.india113)
                      {
                         _loc2_[this.Keys.jump_timestamp] -= 5;
                         this.india113 = _loc2_[this.Keys.jump_timestamp];
                      }
                   } catch(eJD:Error) {}
                }
                 if(this.custom_friction_enabled && this.custom_ground_frictions)
                 {
                    this.apply_custom_ground_physics(false, _loc2_);
                 }
                 var pPhys:* = null;
                 try { if(this.Keys.player_physics) pPhys = _loc2_[this.Keys.player_physics]; } catch(ePP:Error) {}
                 var pVel:* = null;
                 if(pPhys && this.Keys.get_linear_velocity && pPhys[this.Keys.get_linear_velocity])
                 {
                    try {
                       pVel = (pPhys[this.Keys.get_linear_velocity] is Function) ? pPhys[this.Keys.get_linear_velocity]() : pPhys[this.Keys.get_linear_velocity];
                    } catch(ePV:Error) {}
                 }
                 if(pVel && this.Keys.pos_x && this.Keys.pos_y)
                 {
                     if(this.increase_speed && this.hotel112 != _loc2_[this.Keys.player_moving_left])
                     {
                        if(_loc2_[this.Keys.player_moving_left])
                        {
                           pVel[this.Keys.pos_x] -= 0.1;
                        }
                        else
                        {
                           pVel[this.Keys.pos_x] += 0.1;
                        }
                        this.hotel112 = _loc2_[this.Keys.player_moving_left];
                     }
                      if(this.reduce_mass_legit)
                      {
                         if(!this.Keys.anim_class && this.Keys.anim_class_name)
                         {
                            this.Keys.anim_class = this.Keys.get_class(this.Keys.anim_class_name);
                         }
                         if(this.Keys.anim_class && this.Keys.update_coord)
                         {
                            try {
                               this.Keys.anim_class[this.Keys.update_coord](_loc2_,0.05);
                            } catch(e:Error) {}
                         }
                      }
                      if(this.last_speed_jump != pVel[this.Keys.pos_y])
                      {
                         _loc3_ = Number(pVel[this.Keys.pos_y]);
                         if(this.change_jump_speed && (_loc3_ == -5 || (_loc3_ >= -5.15 && _loc3_ <= -4.85)))
                         {
                            pVel[this.Keys.pos_y] = -5.05;
                         }
                        if(this.no_gravity && _loc3_ > -5 && _loc3_ < -4)
                        {
                           pVel[this.Keys.pos_y] = -4.8;
                        }
                        if(this.fall_back_faster && _loc3_ > 4)
                        {
                           pVel[this.Keys.pos_y] += 1;
                        }
                        this.last_speed_jump = Number(pVel[this.Keys.pos_y]);
                     }
                 }
             }
         }
         if(this.macro)
         {
            if(this.InputManager.quasar69 || this.InputManager.ranger70)
            {
               if(_loc2_)
               {
                  if(!_loc2_[this.Keys.is_jumping])
                  {
                     this.cascade133(this.macro_speed,this.InputManager.ranger70 ? (this.french_layout ? uint(Keyboard.Z) : uint(Keyboard.W)) : uint(Keyboard.UP));
                  }
               }
            }
         }
         } catch(e:Error) {}
      }
      
       public function on_discord_update_timer(param1:TimerEvent) : void
       {
          try
          {
             if(this.roomTimers)
             {
                for(var map:* in this.roomTimers)
                {
                   this.roomTimers[map] = this.roomTimers[map] - 1;
                   if(this.roomTimers[map] <= 0)
                   {
                      this.roomTimers[map] = 63;
                   }
                   if(this.Interface && this.Interface.timers_ui)
                   {
                      if(this.Interface[map + "_text"])
                      {
                         this.Interface[map + "_text"].htmlText = map + " - <J>" + this.Interface.time_html(this.roomTimers[map]) + "</J>";
                      }
                   }
                }
             }
             if(this.custom_friction_enabled && this.custom_ground_frictions)
             {
                var _loc2_:* = this.get_player_object();
                if(_loc2_ && this.Keys && this.Keys.player_physics && _loc2_.hasOwnProperty(this.Keys.player_physics))
                {
                   var pBody:* = _loc2_[this.Keys.player_physics];
                   if(pBody && this.Keys.contact_list && pBody.hasOwnProperty(this.Keys.contact_list))
                   {
                      var pEdge:* = pBody[this.Keys.contact_list];
                      var eCount:int = 0;
                      while(pEdge != null && eCount < 30)
                      {
                         if(this.Keys.edge_contact && pEdge.hasOwnProperty(this.Keys.edge_contact))
                         {
                            var pCont:* = pEdge[this.Keys.edge_contact];
                            var otherB:* = (this.Keys.edge_other && pEdge.hasOwnProperty(this.Keys.edge_other)) ? pEdge[this.Keys.edge_other] : null;
                            if(pCont && otherB && this.Keys.contact_friction && pCont.hasOwnProperty(this.Keys.contact_friction))
                            {
                               var oGType:int = 0;
                               try { if(this.Keys.ground_type && otherB.hasOwnProperty(this.Keys.ground_type)) oGType = int(otherB[this.Keys.ground_type]); } catch(eOGT:Error) {}
                               var oGTypeStr:String = String(oGType);
                               if(this.custom_ground_frictions.hasOwnProperty(oGTypeStr))
                               {
                                  pCont[this.Keys.contact_friction] = Number(this.custom_ground_frictions[oGTypeStr]);
                               }
                            }
                         }
                         pEdge = (this.Keys.edge_next && pEdge.hasOwnProperty(this.Keys.edge_next)) ? pEdge[this.Keys.edge_next] : null;
                         eCount++;
                      }
                   }
                }
             }
           }
           catch(e:Error) {}
        }
      
      public function swf_loaded2(param1:Event) : void
      {
         this.lima116 = new Loader();
         this.lima116.contentLoaderInfo.addEventListener(Event.COMPLETE,this.eagle135);
         var _loc2_:LoaderContext = new LoaderContext();
         _loc2_.allowCodeImport = true;
         addChild(this.lima116);
         this.lima116.loadBytes(URLLoader(param1.currentTarget).data,_loc2_);
         var _loc3_:Timer = new Timer(1000);
         _loc3_.addEventListener(TimerEvent.TIMER,this.dynamo134);
         _loc3_.start();
      }
      
      public function on_login_screen_ready(param1:Event) : void
      {
         var _arg1:Event = param1;
         this.apollo53.scaleX = 0.6;
         this.utopia73 = true;
         this.yankee51.text = this.Keys.translate("LO4");
         this.tfm = _arg1.currentTarget.content;
         this.tfm[this.Keys.bypass_code] = 519816;
         this.Keys.app_domain = LoaderInfo(_arg1.target);
         this.yankee51.text = this.Keys.translate("LO5");
         this.apollo53.scaleX = 0.8;
         this.Keys.parse_classes();
         stage.addEventListener(Event.ENTER_FRAME,this.whiskey127);
         stage.addEventListener(KeyboardEvent.KEY_DOWN,this.InputManager.tiger72);
         stage.addEventListener(KeyboardEvent.KEY_UP,this.InputManager.zenith78);
         setTimeout(this.falcon136,5000);
         try
         {
            stage.addEventListener(MouseEvent.RIGHT_CLICK,this.preventDefaultContextMenu);
         }
         catch(error:Error)
         {
            this.xeno102 = false;
         }
         if(this.romeo122)
         {
            addEventListener("enterFrame",this.giraffe137);
         }
      }
      
      public function init_game_classes(param1:* = null) : void
      {
         if(this.apollo53.scaleX != 1)
         {
            this.whiskey49("LO8");
         }
      }
      
      public function preventDefaultContextMenu(param1:*) : void
      {
         param1.preventDefault();
      }
      
      public function get_cheese_angle(param1:Boolean = false) : Number
      {
         var _loc3_:* = undefined;
         if(param1)
         {
            _loc3_ = this.record_movements;
         }
         else if(this.current_map_code in this.Keys.maps)
         {
            _loc3_ = JSONHelper.decode(this.Keys.maps[this.current_map_code]) as Array;
         }
         if(_loc3_)
         {
            return (_loc3_.length + 87) / 30;
         }
         return 0;
      }
      
      public function read_map_code(param1:String) : String
      {
         try {
            if (!this.Keys || !this.Keys.socket_class) return null;
            var prop:* = (param1 == "main") ? this.Keys.main_socket_instance : this.Keys.bulle_socket_instance;
            if (prop && this.Keys.socket_class[prop] && this.Keys.socket_name3) {
               return this.Keys.socket_class[prop][this.Keys.socket_name3];
            }
         } catch(e:Error) {}
         return null;
      }
      
      public function get_val2(param1:String) : *
      {
         try {
            if (!this.Keys || !this.Keys.socket_class) return null;
            var prop:* = (param1 == "main") ? this.Keys.main_socket_instance : this.Keys.bulle_socket_instance;
            if (prop && this.Keys.socket_class[prop] && this.Keys.socket69) {
               return this.Keys.socket_class[prop][this.Keys.socket69];
            }
         } catch(e:Error) {}
         return null;
      }
      
       public function get_socket(param1:String = "main") : *
       {
          try {
             if (!this.Keys || !this.Keys.socket2_class || !this.Keys.socket_name) return null;
             var _loc2_:* = this.infinity139(param1);
             var _loc3_:* = this.get_val2(param1);
             if (_loc2_ == null || _loc3_ == null) return null;
             var sockObj:* = this.Keys.socket2_class[this.Keys.socket_name];
             if (sockObj && sockObj[_loc2_] is Function) {
                var s:* = sockObj[_loc2_](_loc3_);
                return s;
             }
          } catch(e:Error) {
             this.debug_log("[SOCKET] Error in get_socket(" + param1 + "): " + e.message, "WARN");
          }
          return null;
       }
       
       public function apply_custom_ground_physics(forceLog:Boolean = false, explicitPlayer:* = null) : void
       {
          try
          {
             if(!this.custom_friction_enabled || !this.custom_ground_frictions) return;

             var kObj:* = this.Keys;
             var totalGroundsUpdated:int = 0;
             var totalContactsUpdated:int = 0;
             var mouseFixtureUpdated:Boolean = false;
             var worldFound:Boolean = false;

             var activeFric:Number = 0.3;
             if(this.custom_ground_frictions.hasOwnProperty("0"))
             {
                activeFric = Number(this.custom_ground_frictions["0"]);
             }

             // 1. Helper to update fixture friction
             var updateFixture:Function = function(fObj:*, fricVal:Number):void
             {
                if(!fObj || !kObj) return;
                try
                {
                   if(kObj.fixture_set_friction && fObj[kObj.fixture_set_friction] is Function)
                   {
                      fObj[kObj.fixture_set_friction](fricVal);
                   }
                }
                catch(e1:Error) {}
                try
                {
                   if(kObj.ground_friction)
                   {
                      fObj[kObj.ground_friction] = fricVal;
                   }
                }
                catch(e2:Error) {}
             };

             // 2. Helper to update a ground instance
             var updateGroundObject:Function = function(gObj:*):void
             {
                if(!gObj || !kObj) return;
                try
                {
                   var gType:int = 0;
                   try
                   {
                      if(kObj.ground_type && gObj.hasOwnProperty(kObj.ground_type))
                      {
                         gType = int(gObj[kObj.ground_type]);
                      }
                   }
                   catch(eGT:Error) {}
                   var gTypeStr:String = String(gType);
                   var targetFric:Number = custom_ground_frictions.hasOwnProperty(gTypeStr) ? Number(custom_ground_frictions[gTypeStr]) : activeFric;

                   updateFixture(gObj, targetFric);

                   if(kObj.fixture_list)
                   {
                      var fix:* = null;
                      try { fix = gObj[kObj.fixture_list]; } catch(eFL:Error) {}
                      var fCount:int = 0;
                      while(fix != null && fCount < 10)
                      {
                         updateFixture(fix, targetFric);
                         try { fix = (kObj.fixture_next) ? fix[kObj.fixture_next] : null; } catch(eFN:Error) { fix = null; }
                         fCount++;
                      }
                   }

                   totalGroundsUpdated++;
                }
                catch(eG:Error) {}
             };

             // 3. Scan Map instance
             var mapObj:* = null;
             if(kObj && kObj.map_class && kObj.map_instance)
             {
                try { mapObj = kObj.map_class[kObj.map_instance]; } catch(eMO:Error) {}
                if(mapObj)
                {
                   if(kObj.tfm_obj_container)
                   {
                      var gContainer:* = null;
                      try { gContainer = mapObj[kObj.tfm_obj_container]; } catch(eGC:Error) {}
                      if(gContainer)
                      {
                         try
                         {
                            if(gContainer is Array || gContainer.hasOwnProperty("length"))
                            {
                               for(var i:int = 0; i < gContainer.length; i++)
                               {
                                  updateGroundObject(gContainer[i]);
                               }
                            }
                         }
                         catch(eGCL:Error) {}
                      }
                   }

                   if(kObj.obj_container)
                   {
                      var sprContainer:* = null;
                      try { sprContainer = mapObj[kObj.obj_container]; } catch(eSC:Error) {}
                      if(sprContainer)
                      {
                         try
                         {
                            if(sprContainer.hasOwnProperty("numChildren"))
                            {
                               for(var c:int = 0; c < sprContainer.numChildren; c++)
                               {
                                  updateGroundObject(sprContainer.getChildAt(c));
                               }
                            }
                         }
                         catch(eSCH:Error) {}
                      }
                   }
                }
             }

             // 4. Update live Box2D contacts, all room ground bodies, and Player Fixture directly!
             var pEnt:* = explicitPlayer;
             var pBody:* = null;

             try
             {
                if(!pEnt && this.tfm && kObj && kObj.player)
                {
                   try { pEnt = this.tfm[kObj.player]; } catch(eP1:Error) {}
                }
                if(!pEnt && kObj && kObj.chat_class && kObj.chat_instance && kObj.player)
                {
                   try
                   {
                      var ci:* = kObj.chat_class[kObj.chat_instance];
                      if(ci) pEnt = ci[kObj.player];
                   }
                   catch(eP2:Error) {}
                }

                if(pEnt && kObj && kObj.player_physics)
                {
                   try { pBody = pEnt[kObj.player_physics]; } catch(ePB:Error) {}
                   if(pBody)
                   {
                       // 4a. Update mouse fixture friction directly
                       if(kObj.fixture_list)
                       {
                          var pFix:* = null;
                          try { pFix = pBody[kObj.fixture_list]; } catch(ePF:Error) {}
                          var pFC:int = 0;
                          while(pFix != null && pFC < 10)
                          {
                             updateFixture(pFix, activeFric);
                             mouseFixtureUpdated = true;
                             try { pFix = (kObj.fixture_next) ? pFix[kObj.fixture_next] : null; } catch(ePFN:Error) { pFix = null; }
                             pFC++;
                          }
                       }

                       // 4b. Traverse entire Box2D World (ALL ground bodies and shapes in the room!)
                       if(kObj.body_world)
                       {
                          var bWorld:* = null;
                          try { bWorld = pBody[kObj.body_world]; } catch(eBW:Error) {}
                          if(bWorld != null)
                          {
                             worldFound = true;
                             // Traverse all bodies in room and update each fixture with its own ground type friction
                             if(kObj.world_body_list)
                             {
                                var rBody:* = null;
                                try { rBody = bWorld[kObj.world_body_list]; } catch(eWBL:Error) {}
                                var bCount:int = 0;
                                while(rBody != null && bCount < 500)
                                {
                                   if(rBody != pBody)
                                   {
                                      var rGType:int = 0;
                                      try { if(kObj.ground_type && rBody.hasOwnProperty(kObj.ground_type)) rGType = int(rBody[kObj.ground_type]); } catch(eRGT:Error) {}
                                      var rGTypeStr:String = String(rGType);
                                      var rFric:Number = custom_ground_frictions.hasOwnProperty(rGTypeStr) ? Number(custom_ground_frictions[rGTypeStr]) : activeFric;

                                      if(kObj.fixture_list)
                                      {
                                         var rShape:* = null;
                                         try { rShape = rBody[kObj.fixture_list]; } catch(eRS:Error) {}
                                         var sCount:int = 0;
                                         while(rShape != null && sCount < 50)
                                         {
                                            updateFixture(rShape, rFric);
                                            try { rShape = (kObj.fixture_next) ? rShape[kObj.fixture_next] : null; } catch(eSN:Error) { rShape = null; }
                                            sCount++;
                                            totalGroundsUpdated++;
                                         }
                                      }
                                   }
                                   try { rBody = (kObj.body_next) ? rBody[kObj.body_next] : null; } catch(eBN:Error) { rBody = null; }
                                   bCount++;
                                }
                             }

                             // Traverse all active contacts in room
                             if(kObj.world_contact_list)
                             {
                                var rContact:* = null;
                                try { rContact = bWorld[kObj.world_contact_list]; } catch(eWCL:Error) {}
                                var cCount:int = 0;
                                while(rContact != null && cCount < 200)
                                {
                                   if(kObj.contact_friction)
                                   {
                                      try
                                      {
                                         var fixA:* = (kObj.fixture_list && rContact.hasOwnProperty("m_fixtureA")) ? rContact.m_fixtureA : null;
                                         var fixB:* = (kObj.fixture_list && rContact.hasOwnProperty("m_fixtureB")) ? rContact.m_fixtureB : null;
                                         var fAFric:Number = (fixA && kObj.ground_friction && fixA.hasOwnProperty(kObj.ground_friction)) ? Number(fixA[kObj.ground_friction]) : activeFric;
                                         var fBFric:Number = (fixB && kObj.ground_friction && fixB.hasOwnProperty(kObj.ground_friction)) ? Number(fixB[kObj.ground_friction]) : activeFric;
                                         rContact[kObj.contact_friction] = Math.max(fAFric, fBFric);
                                         totalContactsUpdated++;
                                      }
                                      catch(eRCF:Error) {}
                                   }
                                   try { rContact = (kObj.contact_next) ? rContact[kObj.contact_next] : null; } catch(eCN:Error) { rContact = null; }
                                   cCount++;
                                }
                             }
                          }
                       }

                       // 4c. Update active contacts directly on player body
                       if(kObj.contact_list)
                       {
                          var edge:* = null;
                          try { edge = pBody[kObj.contact_list]; } catch(eCL:Error) {}
                          var edgeCount:int = 0;
                          while(edge != null && edgeCount < 50)
                          {
                             try
                             {
                                var otherBody:* = null;
                                try { otherBody = (kObj.edge_other) ? edge[kObj.edge_other] : null; } catch(eEO:Error) {}
                                var oType:int = 0;
                                if(otherBody != null && otherBody != pBody)
                                {
                                   try { if(kObj.ground_type && otherBody.hasOwnProperty(kObj.ground_type)) oType = int(otherBody[kObj.ground_type]); } catch(eOT:Error) {}
                                   var oTypeStr:String = String(oType);
                                   var oFriction:Number = custom_ground_frictions.hasOwnProperty(oTypeStr) ? Number(custom_ground_frictions[oTypeStr]) : activeFric;

                                   var oFix:* = null;
                                   try { oFix = (kObj.fixture_list) ? otherBody[kObj.fixture_list] : null; } catch(eFL2:Error) {}
                                   var fC:int = 0;
                                   while(oFix != null && fC < 10)
                                   {
                                      updateFixture(oFix, oFriction);
                                      try { oFix = (kObj.fixture_next) ? oFix[kObj.fixture_next] : null; } catch(eFN2:Error) { oFix = null; }
                                      fC++;
                                      totalGroundsUpdated++;
                                   }

                                   var contact:* = null;
                                   try { contact = (kObj.edge_contact) ? edge[kObj.edge_contact] : null; } catch(eEC:Error) {}
                                   if(contact != null && kObj.contact_friction)
                                   {
                                      try
                                      {
                                         contact[kObj.contact_friction] = oFriction;
                                         totalContactsUpdated++;
                                      }
                                      catch(eCF:Error) {}
                                   }
                                }
                             }
                             catch(eE:Error) {}

                             try { edge = (kObj.edge_next) ? edge[kObj.edge_next] : null; } catch(eEN:Error) { edge = null; }
                             edgeCount++;
                          }
                       }
                   }
                }
             }
             catch(eP4:Error) {}

             if(forceLog)
             {
                this.debug_log("[CGF DIAG] pEnt=" + (pEnt != null ? "YES" : "NO") + ", pBody=" + (pBody != null ? "YES" : "NO") + ", mouseFixture=" + (mouseFixtureUpdated ? "YES" : "NO") + ", bWorld=" + (worldFound ? "YES" : "NO") + ", activeFric=" + activeFric);
                this.debug_log("[CGF] Live ground physics applied (grounds: " + totalGroundsUpdated + ", contacts: " + totalContactsUpdated + ")");
             }
          }
          catch(e:Error)
          {
             this.debug_log("[CGF ERROR] " + e.message, "ERROR");
          }
       }
       
       public function set_socket(param1:String = "main", param2:* = null) : void
       {
          try {
             if (!this.Keys || !this.Keys.socket2_class || !this.Keys.socket_name) return;
             var _arg1:String = param1;
             var _arg2:* = param2;
             var val:* = this.infinity139(_arg1);
             var val2:* = this.get_val2(_arg1);
             var sock2:* = this.Keys.socket2_class[this.Keys.socket_name];
             if (sock2 && val2 != null && this.Keys.socket_list) {
                if (!sock2[this.Keys.socket_list]) {
                   sock2[this.Keys.socket_list] = new Array();
                }
                sock2[this.Keys.socket_list][val2] = _arg2;
                this.debug_log("[SOCKET] Registered proxy instance for " + _arg1 + " in socket_list[" + val2 + "]", "DEBUG");
             }
             if (sock2 && val != null) {
                sock2[val] = function(param1:int):*
                {
                   try {
                      var _loc2_:* = Keys.socket2_class[Keys.socket_name][Keys.socket_list][param1];
                      if(!_loc2_)
                      {
                         _loc2_ = new Socket();
                         Keys.socket2_class[Keys.socket_name][Keys.socket_list][param1] = _loc2_;
                      }
                      return _loc2_;
                   } catch(e:Error) {}
                   return new Socket();
                };
             }
          } catch(e:Error) {
             this.debug_log("[SOCKET] Error in set_socket(" + param1 + "): " + e.message, "WARN");
          }
       }
      
      public function disney_socket_data_main(param1:ByteArray, param2:Boolean = false) : void
      {
         try {
            var _local5:int = 0;
            var _local6:ByteArray = param1;
            var _arg2:Boolean = param2;
            if(!_local6 || !_local6.bytesAvailable)
            {
               return;
            }
            if(_arg2)
            {
               this.data_id += 1;
            }
            else
            {
               this.data_id = 0;
            }
            if(!this.read_data)
            {
               while(_local6.bytesAvailable > 0)
               {
                  _local5 = _local6.readByte() & 255;
                  this.data_len |= (_local5 & 127) << (7 * this.data_offset);
                  this.data_offset += 1;
                  if((_local5 & 128) == 128 && this.data_offset < 5)
                  {
                     continue;
                  }
                  if(_local6.bytesAvailable > 0)
                  {
                     this.delta108 = _local6.readByte();
                     this.read_data = true;
                  }
                  break;
               }
               if(!this.read_data)
               {
                  return;
               }
            }
            if(this.read_data && _local6.bytesAvailable >= this.data_len)
            {
               this.socket_data.clear();
               try
               {
                  _local6.readBytes(this.socket_data,0,this.data_len);
                  this.jupiter140(this.socket_data,"main");
               }
               catch(e:Error)
               {
                  trace(e);
               }
               this.data_len = 0;
               this.data_offset = 0;
               this.read_data = false;
               if(this.whisper101 && this.whisper101.connected && _local6.bytesAvailable > 0)
               {
                  if(this.data_id < 200)
                  {
                     this.disney_socket_data_main(_local6,true);
                  }
                  else
                  {
                     this.disney_socket_data_main(_local6,false);
                  }
               }
            }
         } catch(e:Error) {}
      }
      
      public function main_socket_data(param1:ProgressEvent) : void
      {
         this.krypton141(null,false,"main");
      }
      
      public function bulle_socket_data(param1:ProgressEvent) : void
      {
         this.krypton141(null,false,"bulle");
      }
      
      public function process_socket_bytes(param1:ProgressEvent = null, param2:Boolean = false, param3:String = null) : void
      {
         try {
            var _local5:int = 0;
            var _arg1:ProgressEvent = param1;
            var _arg2:Boolean = param2;
            var _arg3:String = param3;
            if (!this.Keys || !this.Keys.socket_class) return;
            var _local4:* = this.Keys.socket_class[this.Keys[_arg3 + "_socket_instance"]];
            var _local6:Socket = this.x_ray128(_arg3);
            if(!_local6 || !_local4 || !_local6.bytesAvailable)
            {
               return;
            }
            if(_arg2)
            {
               _local4[this.Keys.data_id] += 1;
            }
            else
            {
               _local4[this.Keys.data_id] = 0;
            }
            if(!_local4[this.Keys.read_data])
            {
               while(_local6.bytesAvailable > 0)
               {
                  _local5 = _local6.readByte() & 255;
                  _local4[this.Keys.data_len] |= (_local5 & 127) << (_local4[this.Keys.data_offset] * 7);
                  _local4[this.Keys.data_offset] += 1;
                  if((_local5 & 128) == 128 && _local4[this.Keys.data_offset] < 5)
                  {
                     continue;
                  }
                  _local4[this.Keys.read_data] = true;
                  break;
               }
               if(!_local4[this.Keys.read_data])
               {
                  return;
               }
            }
            if(Boolean(_local4[this.Keys.read_data]) && _local6.bytesAvailable >= _local4[this.Keys.data_len])
            {
               _local4[this.Keys.socket_data].clear();
               try
               {
                  _local6.readBytes(_local4[this.Keys.socket_data],0,_local4[this.Keys.data_len]);
                  this.lightning142(_local4[this.Keys.socket_data],_arg3);
               }
               catch(e:Error)
               {
                  trace(e);
               }
               _local4[this.Keys.data_len] = 0;
               _local4[this.Keys.data_offset] = 0;
               _local4[this.Keys.read_data] = false;
               if(_local6.connected && _local6.bytesAvailable > 0)
               {
                  if(_local4[this.Keys.data_id] < 200)
                  {
                     this.krypton141(null,true,_arg3);
                  }
                  else
                  {
                     this.krypton141(null,false,_arg3);
                  }
               }
            }
         } catch(e:Error) {}
      }
      
       public function on_main_socket_connect(param1:Event) : void
       {
          this.debug_log("[SOCKET main] Socket connect/close event dispatched (" + param1.type + ")", "WARN");
          this.maverick143(param1,this.main_socket_data,this.apollo131);
       }
       
       public function on_bulle_socket_connect(param1:Event) : void
       {
          this.debug_log("[SOCKET bulle] Socket connect/close event dispatched (" + param1.type + ")", "WARN");
          this.maverick143(param1,this.bulle_socket_data,this.beacon132);
       }
       
       public function on_socket_close(param1:Event, param2:Function, param3:Function) : void
       {
          this.debug_log("[SOCKET] Detaching listeners due to CLOSE event (" + param1.type + ")", "WARN");
          param1.currentTarget.removeEventListener(ProgressEvent.SOCKET_DATA,param2);
          param1.currentTarget.removeEventListener(Event.CLOSE,param3);
       }
      
      public function physics_frame_loop() : void
      {
         var items:Array;
         var p:ByteArray = null;
         var item:String = null;
         var parts:Array = null;
         var custom:String = null;
         var realCustom:Array = null;
         var x:int = 0;
         var look:Array = this.player_look.split(";");
         p = new ByteArray();
         p.writeShort(int(look[0]));
         items = look[1].split(",");
         for each(item in items)
         {
            if(item.indexOf("_") != -1)
            {
               parts = item.split("_");
               custom = parts.length >= 2 ? String(parts[1]) : "";
               realCustom = custom == "" ? [] : custom.split("+");
               p.writeInt(int(parts[0]));
               p.writeByte(realCustom.length);
               x = 0;
               while(x < realCustom.length)
               {
                  p.writeInt(parseInt(realCustom[x],16));
                  x++;
               }
            }
            else
            {
               p.writeInt(int(item));
               p.writeByte(0);
            }
         }
         try
         {
            p.writeInt(parseInt(this.kilo115,16));
         }
         catch(e:Error)
         {
            p.writeInt(parseInt("78583A",16));
         }
         this.Keys.packet_handler_class[this.Keys.packet_handler](this.PacketManager.parse_packet(20,17,p));
      }
      
      public function on_shaman_spawn_object(param1:int) : void
      {
         var _loc8_:String = null;
         var _loc2_:int = param1 > 9999 ? int((param1 - 10000) / 10000) : int(param1 / 100);
         var _loc3_:int = param1 > 9999 ? int(param1 % 1000) : (param1 > 999 ? int(param1 % 100) : (param1 > 99 ? int(param1 % (100 * _loc2_)) : param1));
         var _loc5_:Array;
         var _loc4_:Array;
         var _loc6_:Array = (_loc5_ = (_loc4_ = this.player_look.split(";"))[1].split(",")).slice();
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_.length)
         {
            if(_loc6_[_loc7_].indexOf("_") != -1)
            {
               _loc6_[_loc7_] = _loc6_[_loc7_].split("_")[0];
            }
            _loc7_++;
         }
         if(_loc2_ <= 10)
         {
            _loc5_[_loc2_] = _loc6_[_loc2_] == _loc3_.toString() ? "0" : _loc3_.toString();
         }
         else if(_loc2_ == 21)
         {
            _loc4_[0] = "1";
            _loc8_ = _loc3_ == 0 ? "bd9067" : (_loc3_ == 1 ? "593618" : (_loc3_ == 2 ? "8c887f" : (_loc3_ == 3 ? "dfd8ce" : (_loc3_ == 4 ? "4e443a" : (_loc3_ == 5 ? "e3c07e" : (_loc3_ == 6 ? "272220" : "78583a"))))));
            this.kilo115 = this.kilo115 == _loc8_ ? "78583a" : _loc8_;
         }
         else
         {
            _loc4_[0] = _loc4_[0] == _loc3_.toString() ? "1" : _loc3_.toString();
            this.kilo115 = "78583a";
         }
         this.player_look = _loc4_[0] + ";" + _loc5_.join(",");
         this.neptune144();
      }
      
      public function anti_gravity_update() : *
      {
         var _loc1_:ByteArray = new ByteArray();
         _loc1_.writeInt(999999999);
         _loc1_.writeInt(999999999);
         _loc1_.writeUTF(this.player_look);
         this.PacketManager.writeEncoded(_loc1_,this.bought_items.length);
         var _loc2_:int = 0;
         while(_loc2_ < this.bought_items.length)
         {
            this.PacketManager.writeEncoded(_loc1_,this.bought_items[_loc2_]);
            _loc1_.writeByte(0);
            this.PacketManager.writeEncoded(_loc1_,-1);
            _loc2_++;
         }
         _loc1_.writeInt(0);
         _loc1_.writeByte(0);
         _loc1_.writeInt(0);
         _loc1_.writeShort(0);
         this.PacketManager.writeEncoded(_loc1_,0);
         this.PacketManager.writeEncoded(_loc1_,0);
         this.Keys.packet_handler_class[this.Keys.packet_handler](this.PacketManager.parse_packet(8,20,_loc1_));
      }
      
      public function handle_clientbound_packet(param1:ByteArray, param2:String) : *
      {
         var _loc4_:ByteArray = null;
         var _loc9_:ByteArray = null;
         var _loc10_:Array = null;
         var _loc11_:* = undefined;
         var _id:int = 0;
         var map:String = "";
         var main_instance:* = this;
         var _len:int = 0;
         var i:int = 0;
         var roomname:String = "";
         var mices:int = 0;
         var b:int = 0;
         var pn:String = "";
         var p:ByteArray = null;
         var x:int = 0;
         var soft_map:String = "";
         var map_code:int = 0;
         var new_xml:ByteArray = null;
         var new_packet:* = null;
         var xml:* = null;
         var sNodes:* = null;
         var pElement:* = null;
         var sNode:* = null;
         var idk1:* = null;
         var idk2:* = null;
         var idk3:* = null;
         var send:Boolean = true;
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.writeObject(param1);
         _loc3_.position = 0;
         var _loc5_:uint = (_loc4_ = _loc3_.readObject()).readUnsignedByte();
         var _loc6_:uint = _loc4_.readUnsignedByte();
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         // this.debug_log("[PACKET OUT " + param2 + "] C: " + _loc5_ + ", CC: " + _loc6_ + " (len: " + _loc4_.length + ")");
         _loc9_ = new ByteArray();
         if(_loc5_ == 6)
         {
            if(_loc6_ == 26)
            {
               if((_loc10_ = _loc10_ = (_loc9_ = this.decrypt(_loc4_)).readUTF().split(" "))[0] == "titre" && this.all_titles)
               {
                  _loc8_ = false;
                  this.custom_title = Number(_loc10_[1]);
                  (_loc9_ = new ByteArray()).writeByte(1);
                  _loc9_.writeShort(this.custom_title);
                  this.Keys.packet_handler_class[this.Keys.packet_handler](this.PacketManager.parse_packet(100,72,_loc9_));
               }
               if(_loc10_[0] == "save")
               {
                  _loc8_ = false;
                  this.PacketManager.save_config();
               }
               _loc9_.position = 0;
               _loc7_ = true;
            }
         }
         if(_loc5_ == 20)
         {
            if(_loc6_ == 18 && this.custom_shop)
            {
               this.orion145(_loc4_.readInt());
               _loc8_ = false;
            }
            if(_loc6_ == 19 && this.custom_shop)
            {
               _loc11_ = _loc4_.readInt();
               this.bought_items.push(_loc11_);
               _loc9_.writeInt(_loc11_);
               _loc9_.writeByte(0);
               this.Keys.packet_handler_class[this.Keys.packet_handler](this.PacketManager.parse_packet(20,2,_loc9_));
               this.phoenix146();
               _loc8_ = false;
            }
         }
         if(_loc5_ == 26)
         {
            if(_loc6_ == 13)
            {
               _loc9_.writeByte(26);
               _loc9_.writeByte(13);
               _loc9_.writeShort(59);
               this.quasar147(_loc9_,param2);
               return;
            }
            if(_loc6_ == 28)
            {
               var value:int = _loc4_.readShort();
               this.PacketManager.save_movement();
               this.save_movement(value,"info");
            }
         }
         if(_loc5_ == 60)
         {
            if(_loc6_ == 3)
            {
               _loc9_ = this.decrypt(_loc4_);
               _loc7_ = true;
            }
         }
         if(_loc7_ && _loc8_)
         {
            (_loc4_ = new ByteArray()).writeByte(_loc5_);
            _loc4_.writeByte(_loc6_);
            _loc9_.position = 0;
            _loc4_.writeBytes(_loc9_);
            this.need_to_crypt = true;
         }
         if(_loc8_)
         {
            _loc4_.position = 0;
            this.quasar147(_loc4_,param2);
         }
      }
      
      public function handle_serverbound_packet(param1:ByteArray, param2:String) : void
      {
         var packet:ByteArray;
         var C:uint;
         var CC:uint;
         var send:Boolean;
         var player:* = undefined;
         var idk1:* = undefined;
         var xml_length:int = 0;
         var xml:* = undefined;
         var idk2:* = undefined;
         var idk3:* = undefined;
         var new_packet:* = undefined;
         var sNodes:XMLList = null;
         var pElement:XML = null;
         var new_xml:* = undefined;
         var sNode:XML = null;
         var time:* = undefined;
         var p:* = undefined;
         var _name:* = undefined;
         var _local_3:int = 0;
         var _local_2:int = 0;
         var _look:* = undefined;
         var x:int = 0;
         var look:* = undefined;
         var tmp:* = undefined;
         var clr:* = undefined;
         var args:Array = null;
         var soft_map:String = "";
         var map_code:int = 0;
         var _id:int = 0;
         var map:String = "";
         var main_instance:* = this;
         var _len:int = 0;
         var i:int = 0;
         var roomname:String = "";
         var mices:int = 0;
         var b:int = 0;
         var pn:String = "";
         var _arg1:ByteArray = param1;
         var _arg2:String = param2;
         var _local3:ByteArray = new ByteArray();
         _local3.writeObject(_arg1);
         _local3.position = 0;
         packet = _local3.readObject();
         C = packet.readUnsignedByte();
         CC = packet.readUnsignedByte();
         send = true;
         // if(C == 26 || C == 5 || C == 8 || C == 28 || C == 144 || C == 60)
         // {
         //    this.debug_log("[PACKET " + _arg2 + "] C: " + C + ", CC: " + CC + " (len: " + packet.length + ")");
         // }
         if(this.tfm[this.Keys.player_list])
         {
            player = this.tfm[this.Keys.player_list];
         }
         if(C == 1 && CC == 1)
         {
            args = packet.readUTF().split(String.fromCharCode(1));
            C = uint(args[0].charCodeAt());
            CC = uint(args[0].charCodeAt(1));
            if(C == 8)
            {
               if(CC == 5)
               {
                  if(args[1] == this.tfm[this.Keys.player][this.Keys.player_id])
                  {
                     this.wraith75();
                  }
               }
            }
         }
         if(C == 5)
         {
            if(CC == 2)
            {
               if(!this.Interface)
               {
                  this.Interface = new disney.core.Interface();
               }
               this.PacketManager.disable_auto_play();
               clearTimeout(this.insta_death_timeout);
               clearTimeout(this.insta_win_timeout);
               clearTimeout(this.insta_move_timeout);
               this.nova92 = false;
               this.player_has_cheese = false;
               this.ultra99 = packet.readInt();
               this.current_map_code = "@" + this.ultra99;
               idk1 = packet.readShort();
               this.current_round_code = packet.readByte();
               xml_length = packet.readInt();
               xml = "";
               if(xml_length)
               {
                  _local3 = new ByteArray();
                  packet.readBytes(_local3,0,xml_length);
                  _local3.uncompress("zlib");
                  _local3.position = 0;
                  xml = _local3.readUTFBytes(_local3.length);
               }
                this.current_map_raw_xml = xml;
                this.current_map_xml = xml;
                this.map_width = this.PacketManager.get_map_width(this.current_map_xml);
                idk2 = packet.readUTF();
                idk3 = packet.readByte();
                this.reverse_map = packet.readBoolean();
                var b1:Boolean = packet.readBoolean();
                var b2:Boolean = packet.readBoolean();
                var b3:Boolean = packet.readBoolean();
                var i1:int = packet.readInt();
                
                this.current_map_params = {
                   "ultra99": this.ultra99,
                   "idk1": idk1,
                   "round_code": this.current_round_code,
                   "raw_xml": this.current_map_raw_xml,
                   "idk2": idk2,
                   "idk3": idk3,
                   "reverse_map": this.reverse_map,
                   "b1": b1,
                   "b2": b2,
                   "b3": b3,
                   "i1": i1
                };
                if(!this.yonder103)
                {
                   this.Interface.oscar41(true);
                }
                else if(this.soft_mode_map)
                {
                   soft_map = this.soft_list[this.soft_mode_map];
                   if(!soft_map)
                   {
                      this.Interface.save_soft_button[this.Keys.set_button_state](true);
                   }
                }
                if(this.soft_mode && Boolean(this.soft_list))
                {
                   if(this.current_map_code in this.soft_list)
                   {
                      soft_map = this.soft_list[this.current_map_code];
                      if(soft_map)
                      {
                         this.Interface.del_soft_button[this.Keys.set_button_state](true);
                         new_xml = new ByteArray();
                         new_xml.writeUTFBytes(soft_map);
                         new_xml.compress("zlib");
                         new_packet = this.PacketManager.new_map_packet(this.ultra99,idk1,this.current_round_code,new_xml,idk2,idk3,this.reverse_map,b1,b2,b3,i1);
                         this.Keys.packet_handler_class[this.Keys.packet_handler](new_packet);
                         this.debug_log("[MAP] Applied custom XML ground mods to map " + this.current_map_code);
                         send = false;
                      }
                   }
                }
                if(xml && xml.length > 0 && send)
                {
                   xml = new XML(xml);
                   sNodes = xml..S.S;
                   pElement = xml.P[0];
                   if(this.replace_wood)
                   {
                      for each(sNode in sNodes)
                      {
                         if(sNode.@T == "0" || sNode.@T == "12")
                         {
                            sNode.@P = sNode.@P.split(",").map(function(param1:String, param2:int, param3:Array):String
                            {
                               return param2 == 2 ? "1" : param1;
                            }).join(",");
                            sNode.@P = sNode.@P.split(",").map(function(param1:String, param2:int, param3:Array):String
                            {
                               return param2 == 3 ? "0.2" : param1;
                            }).join(",");
                         }
                      }
                   }
                   if(this.double_friction_chocolate || this.half_friction_chocolate)
                   {
                      for each(sNode in sNodes)
                      {
                         if(sNode.@T == "4")
                         {
                            sNode.@P = sNode.@P.split(",").map(function(param1:String, param2:int, param3:Array):String
                            {
                               return param2 == 2 ? (this.double_friction_chocolate ? String(Number(param1) * 2) : String(Number(param1) / 2)) : param1;
                            }).join(",");
                         }
                      }
                   }
                   if(this.slipery_ice)
                   {
                      for each(sNode in sNodes)
                      {
                         if(sNode.@T == "1")
                         {
                            sNode.@P = sNode.@P.split(",").map(function(param1:String, param2:int, param3:Array):String
                            {
                               return param2 == 3 ? String((parseFloat(param1) == 0.2 ? parseFloat(param1) + 0.05 : parseFloat(param1)).toString()) : param1;
                            }).join(",");
                         }
                      }
                   }
                   if(this.tramp_force)
                   {
                      for each(sNode in sNodes)
                      {
                         if(sNode.@T == "2")
                         {
                            sNode.@P = sNode.@P.split(",").map(function(param1:String, param2:int, param3:Array):String
                            {
                               return param2 == 3 ? (parseFloat(param1) + 0.1).toString() : param1;
                            }).join(",");
                         }
                      }
                   }
                   if(this.custom_friction_enabled && this.custom_ground_frictions)
                   {
                      for each(sNode in sNodes)
                      {
                         var gTypeStr:String = String(sNode.@T);
                         if(this.custom_ground_frictions.hasOwnProperty(gTypeStr))
                         {
                            var targetFrictionVal:String = String(this.custom_ground_frictions[gTypeStr]);
                            var pStr:String = String(sNode.@P);
                            var pParts:Array = (pStr && pStr.length > 0) ? pStr.split(",") : ["0","0","0.3","0.2","0","0","0","0"];
                            while(pParts.length < 4)
                            {
                               pParts.push("0");
                            }
                            pParts[2] = targetFrictionVal;
                            sNode.@P = pParts.join(",");
                         }
                      }
                   }
                   if(this.disable_nightmode)
                   {
                      if(pElement.hasOwnProperty("@N"))
                      {
                         delete pElement.@N;
                      }
                   }
                   if(this.force_dodue)
                   {
                      if(pElement.hasOwnProperty("@dodue"))
                      {
                         delete pElement.@dodue;
                      }
                   }
                   if(this.custom_background && map_code != 801)
                   {
                      if(this.custom_background_id is String)
                      {
                         pElement.@D = this.custom_background_id;
                      }
                      else if(this.custom_background_id == 6969)
                      {
                         if(pElement.hasOwnProperty("@F"))
                         {
                            delete pElement.@F;
                         }
                      }
                      else
                      {
                         pElement.@F = this.custom_background_id.toString();
                      }
                   }
                   xml = xml.toXMLString().replace(new RegExp(">\\s+<","g"),"><").replace(new RegExp("\\/>(?!\\s)","g")," />");
                   new_xml = new ByteArray();
                   new_xml.writeUTFBytes(xml);
                   new_xml.compress("zlib");
                   new_packet = this.PacketManager.new_map_packet(this.ultra99,idk1,this.current_round_code,new_xml,idk2,idk3,this.reverse_map,b1,b2,b3,i1);
                   this.Keys.packet_handler_class[this.Keys.packet_handler](new_packet);
                   this.debug_log("[MAP] Applied custom XML ground mods to map " + this.current_map_code);
                   send = false;
                }
               this.Interface.mike39();
               if(this.current_map_code in this.Keys.maps)
               {
                  this.Interface.del_button[this.Keys.set_button_state](true);
               }
               if(this.robot)
               {
                  stage.addEventListener(Event.ENTER_FRAME,this.PacketManager.play_map);
                  if(this.current_map_code in this.Keys.maps)
                  {
                     if(this.robot_alert)
                     {
                        this.ranger148("RBA_A");
                     }
                  }
               }
               if(this.recording || this.self_record)
               {
                  this.Interface.set_status("rec");
                  this.wraith75();
               }
               if(this.insta_death2)
               {
                  this.insta_death_timeout = setTimeout(this.PacketManager.player_death,Number(this.Interface["IND_input"][this.Keys.text_field].text) * 1000);
               }
               if(this.insta_move)
               {
                  this.insta_move_timeout = setTimeout(this.PacketManager.player_move,Number(this.Interface["INM_input"][this.Keys.text_field].text) * 1000);
               }
               if(this.insta_win)
               {
                  this.insta_win_timeout = setTimeout(this.PacketManager.player_victory,Number(this.Interface["INW_input"][this.Keys.text_field].text) * 1000);
               }
            }
            if(CC == 21)
            {
               packet.readBoolean();
               this.juliet114 = packet.readUTF();
               this.debug_log("[ROOM] Entered room: " + this.juliet114);
               var roomLower:String = this.juliet114.toLocaleLowerCase();
               this.vortex74 = roomLower.indexOf("#records") != -1;
               this.zephyr104 = roomLower.indexOf("bootcamp") != -1;
               this.yonder103 = roomLower.indexOf("editeur") != -1 || roomLower.indexOf("editor") != -1;
               if(send)
               {
                  try
                  {
                     _arg1.position = 0;
                  }
                  catch(ePos:Error) {}
                  this.Keys.packet_handler_class[this.Keys.packet_handler](_arg1);
               }
               if(this.yonder103)
               {
                  if(this.soft_mode_map_xml)
                  {
                     setTimeout(this.PacketManager.new_load_map_packet,500,this.soft_mode_map_xml);
                     this.soft_mode_map_xml = "";
                  }
               }
               else
               {
                  this.soft_mode_map = "";
               }
               if(!this.vortex74)
               {
                  this.recording = false;
                  this.Interface.set_status();
               }
            }
            if(CC == 22)
            {
               time = packet.readShort();
               if(this.custom_rpc)
               {
                  this.set_status(this.juliet114,time + 1,0);
               }
               if(this.juliet114.indexOf("racing") >= 0 || this.juliet114.indexOf("Racing") >= 0)
               {
                  this.roomTimers[this.juliet114] = time;
               }
            }
         }
         if(C == 8)
         {
            if(CC == 6)
            {
               packet.readByte();
               _id = packet.readInt();
               packet.readShort();
               packet.readByte();
               if(_id == this.tfm[this.Keys.player][this.Keys.player_id])
               {
                  if(this.recording)
                  {
                     if(!this.nova92 && !this.PacketManager.playing)
                     {
                        this.save_movement(0,"hole");
                        this.current_map_data = JSONHelper.encode(this.record_movements);
                        this.Interface.preview_button[this.Keys.set_button_state](this.maps_allowed);
                        map = this.Keys.maps[this.current_map_code];
                        this.Interface.save_button[this.Keys.set_button_state](!map);
                     }
                     else
                     {
                        this.nova92 = false;
                     }
                  }
                  if(this.self_record)
                  {
                     if(!this.nova92 && !this.PacketManager.playing)
                     {
                        this.save_movement(0,"hole");
                        this.current_map_data = JSONHelper.encode(this.record_movements);
                        main_instance = this;
                        this.Interface.romeo44(this.Keys.translate("SRB_pp").replace("{0}",this.hawk138().toFixed(2)).replace("{1}",this.hawk138(true).toFixed(2)),function(param1:*):*
                        {
                           if(param1)
                           {
                              if(main_instance.current_map_code in main_instance.Keys.maps)
                              {
                                 main_instance.PacketManager.handle_del_btn();
                              }
                              main_instance.PacketManager.handle_save_btn();
                           }
                           main_instance.Interface.set_status("wait");
                        });
                     }
                     else
                     {
                        this.nova92 = false;
                     }
                  }
                  this.wraith75();
                  this.foxtrot110 = packet.readUnsignedShort();
               }
            }
            if(CC == 16)
            {
               if(this.all_titles || this.custom_shop)
               {
                  try
                  {
                     p = new ByteArray();
                     _name = packet.readUTF();
                     p.writeUTF(_name);
                     p.writeInt(packet.readInt());
                     p.writeInt(packet.readInt());
                     p.writeShort(packet.readShort());
                     p.writeUTF(packet.readUTF());
                     p.writeUTF(packet.readUTF());
                     _local_3 = 0;
                     while(_local_3 < 10)
                     {
                        p.writeInt(packet.readInt());
                        _local_3++;
                     }
                     if(_name == this.player_name && this.all_titles)
                     {
                        packet.readShort();
                        p.writeShort(this.custom_title > 0 ? this.custom_title : 487);
                        var oldTitleCount:int = packet.readShort();
                        _local_3 = 0;
                        while(_local_3 < oldTitleCount)
                        {
                           packet.readShort();
                           packet.readByte();
                           _local_3++;
                        }
                        var titlesStartPos:int = int(p.position);
                        p.writeShort(0);
                        var titlesWritten:int = 0;
                        _local_3 = 0;
                        while(_local_3 < 572)
                        {
                           if(!(_local_3 >= 440 && _local_3 <= 459 || _local_3 >= 131 && _local_3 <= 199 || _local_3 >= 203 && _local_3 <= 209 || _local_3 == 239 || _local_3 == 434 || _local_3 == 534))
                           {
                              p.writeShort(_local_3);
                              p.writeByte(1);
                              titlesWritten++;
                           }
                           _local_3++;
                        }
                        for each(x in [440,442,444,445,446,447,448,449,450,451,452,453,454,534])
                        {
                           p.writeShort(x);
                           p.writeByte(9);
                           titlesWritten++;
                        }
                        var endPos:int = int(p.position);
                        p.position = titlesStartPos;
                        p.writeShort(titlesWritten);
                        p.position = endPos;
                     }
                     else
                     {
                        p.writeShort(packet.readShort());
                        _local_2 = packet.readShort();
                        p.writeShort(_local_2);
                        _local_3 = 0;
                        while(_local_3 < _local_2)
                        {
                           p.writeShort(packet.readShort());
                           p.writeByte(packet.readByte());
                           _local_3++;
                        }
                     }
                     _look = packet.readUTF();
                     if(_name == this.player_name && this.custom_shop && this.player_look)
                     {
                        p.writeUTF(this.player_look + ";" + this.kilo115);
                     }
                     else
                     {
                        p.writeUTF(_look);
                     }
                     while(packet.bytesAvailable > 0)
                     {
                        p.writeByte(packet.readByte());
                     }
                     p.position = 0;
                     this.Keys.packet_handler_class[this.Keys.packet_handler](this.PacketManager.parse_packet(8,16,p));
                     send = false;
                  }
                  catch(eProf:Error)
                  {
                     send = true;
                  }
               }
               else
               {
                  send = true;
               }
            }
            if(CC == 20 && this.custom_shop)
            {
               packet.writeInt(999999999);
               packet.writeInt(999999999);
               packet.position = 0;
               this.Keys.packet_handler_class[this.Keys.packet_handler](packet);
               send = false;
            }
         }
         if(C == 20)
         {
            if(CC == 15 && this.custom_shop)
            {
               packet.writeInt(999999999);
               packet.writeInt(999999999);
               packet.position = 0;
               this.Keys.packet_handler_class[this.Keys.packet_handler](packet);
               send = false;
            }
         }
         if(C == 26)
         {
            if(CC == 2)
            {
               packet.readInt();
               this.player_name = packet.readUTF();
               this.debug_log("[LOGIN] Handshake authenticated as: " + this.player_name, "INFO");
            }
            if(CC == 3)
            {
               this.debug_log("[LOGIN] Handshake complete (CC=3). Initializing LO6 injection.", "INFO");
               this.tfm[this.Keys.loader_url] = "app:/Transformice.swf/[[DYNAMIC]]/2/[[DYNAMIC]]/3";
               this.yankee51.text = this.Keys.translate("LO6");
               this.apollo53.scaleX = 1;
               setTimeout(this.shadow149,3500);
            }
            if(CC == 8)
            {
               this.debug_log("[LOGIN] Login / Session response (CC=8) received.", "INFO");
            }
            if(CC == 12)
            {
               this.debug_log("[LOGIN] Successfully logged into Transformice account (CC=12).", "INFO");
            }
            if(CC == 35)
            {
               this.roomList = [];
               _len = packet.readByte();
               i = 0;
               while(_len > i)
               {
                  packet.readByte();
                  ++i;
               }
               this.charlie107 = packet.readByte();
               while(packet.bytesAvailable)
               {
                  if(packet.readByte() == 0)
                  {
                     packet.readUTF();
                     packet.readUTF();
                     roomname = packet.readUTF();
                     mices = packet.readShort();
                     if((roomname.indexOf("racing") >= 0 || roomname.indexOf("Racing") >= 0) && mices > 9)
                     {
                        this.roomList.push(roomname);
                     }
                     packet.readShort();
                     if(packet.readBoolean())
                     {
                        packet.readInt();
                        packet.readInt();
                        packet.readInt();
                        x = packet.readByte();
                        b = 0;
                        while(x > b)
                        {
                           packet.readByte();
                           ++b;
                        }
                     }
                  }
                  else
                  {
                     packet.readUTF();
                     packet.readUTF();
                     packet.readUTF();
                     packet.readUTF();
                     packet.readUTF();
                     packet.readUTF();
                  }
               }
            }
         }
         if(C == 28)
         {
            if(CC == 50)
            {
               send = true;
            }
         }
         if(C == 144)
         {
            if(CC == 1)
            {
               p = new ByteArray();
               p.writeShort(packet.readShort());
               while(packet.bytesAvailable)
               {
                  pn = packet.readUTF();
                  p.writeUTF(pn);
                  p.writeInt(packet.readInt());
                  p.writeBoolean(packet.readBoolean());
                  p.writeByte(packet.readByte());
                  p.writeShort(packet.readShort());
                  p.writeByte(packet.readByte());
                  if(pn == this.player_name && this.all_titles)
                  {
                     packet.readShort();
                     packet.readByte();
                     p.writeShort(this.custom_title);
                     p.writeByte(9);
                  }
                  else
                  {
                     p.writeShort(packet.readShort());
                     p.writeByte(packet.readByte());
                  }
                  p.writeByte(packet.readByte());
                  p.writeUTF(packet.readUTF());
                  if(pn == this.player_name)
                  {
                     look = packet.readUTF();
                     tmp = packet.readBoolean();
                     clr = packet.readInt();
                     if(this.custom_shop)
                     {
                        p.writeUTF(this.player_look);
                        p.writeBoolean(tmp);
                        p.writeInt(parseInt(this.kilo115,16));
                     }
                     else
                     {
                        p.writeUTF(look);
                        p.writeBoolean(tmp);
                        p.writeInt(clr);
                        this.player_look = look;
                     }
                  }
                  else
                  {
                     p.writeUTF(packet.readUTF());
                     p.writeBoolean(packet.readBoolean());
                     p.writeInt(packet.readInt());
                  }
                  p.writeInt(packet.readInt());
                  p.writeInt(packet.readInt());
                  p.writeInt(packet.readInt());
                  p.writeByte(packet.readUnsignedByte());
               }
               this.Keys.packet_handler_class[this.Keys.packet_handler](this.PacketManager.parse_packet(144,1,p));
               send = false;
            }
            if(CC == 2)
            {
               packet.readUTF();
               if(packet.readInt() == this.tfm[this.Keys.player][this.Keys.player_id])
               {
                  this.player_has_cheese = false;
                  try
                  {
                     if(!this.Interface && this.Keys && this.Keys.ui_button_class && this.Keys.ui_text_field_class && this.Keys.ui_element_class)
                     {
                        this.Interface = new disney.core.Interface();
                     }
                  }
                  catch(eInt1:Error)
                  {
                     this.debug_log("[UI] Warning on map Interface init: " + eInt1.message, "WARN");
                  }
                  this.PacketManager.disable_auto_play();
                  clearTimeout(this.insta_death_timeout);
                  clearTimeout(this.insta_move_timeout);
                  clearTimeout(this.insta_win_timeout);
                  this.nova92 = false;
                  this.player_has_cheese = false;
                  this.ultra99 = packet.readInt();
                  this.current_map_code = "@" + this.ultra99;
                  idk1 = packet.readShort();
                  this.current_round_code = packet.readByte();
                  xml_length = packet.readInt();
                  xml = "";
                  if(xml_length)
                  {
                     try
                     {
                        _local3 = new ByteArray();
                        packet.readBytes(_local3,0,xml_length);
                        _local3.uncompress("zlib");
                        _local3.position = 0;
                        xml = _local3.readUTFBytes(_local3.length);
                     }
                     catch(eXML:Error)
                     {
                        this.debug_log("[MAP] Error uncompressing map XML: " + eXML.message, "WARN");
                     }
                  }
                  this.current_map_raw_xml = xml;
                  this.current_map_xml = xml;
                  this.map_width = this.PacketManager.get_map_width(this.current_map_xml);
                  idk2 = packet.readUTF();
                  idk3 = packet.readByte();
                  this.reverse_map = packet.readBoolean();
                  var b1:Boolean = packet.readBoolean();
                  var b2:Boolean = packet.readBoolean();
                  var b3:Boolean = packet.readBoolean();
                  var i1:int = packet.readInt();
                  this.debug_log("[MAP] New map received: " + this.current_map_code + " | Round: " + this.current_round_code + " | XML Length: " + (xml ? xml.length : 0));
                  this.current_map_params = {
                     "ultra99": this.ultra99,
                     "idk1": idk1,
                     "round_code": this.current_round_code,
                     "raw_xml": this.current_map_raw_xml,
                     "idk2": idk2,
                     "idk3": idk3,
                     "reverse_map": this.reverse_map,
                     "b1": b1,
                     "b2": b2,
                     "b3": b3,
                     "i1": i1
                  };
                  if(this.Interface)
                  {
                     if(!this.yonder103)
                     {
                        this.Interface.oscar41(true);
                     }
                     else if(this.soft_mode_map)
                     {
                        soft_map = this.soft_list[this.soft_mode_map];
                        if(!soft_map && this.Interface.save_soft_button && this.Keys.set_button_state)
                        {
                           this.Interface.save_soft_button[this.Keys.set_button_state](true);
                        }
                     }
                  }
                  if(this.soft_mode && Boolean(this.soft_list))
                  {
                     if(this.current_map_code in this.soft_list)
                     {
                        soft_map = this.soft_list[this.current_map_code];
                        if(soft_map)
                        {
                           try
                           {
                              if(this.Interface && this.Interface.del_soft_button && this.Keys.set_button_state)
                              {
                                 this.Interface.del_soft_button[this.Keys.set_button_state](true);
                              }
                              new_xml = new ByteArray();
                              new_xml.writeUTFBytes(soft_map);
                              new_xml.compress("zlib");
                              new_packet = this.PacketManager.new_map_packet(this.ultra99,idk1,this.current_round_code,new_xml,idk2,idk3,this.reverse_map,b1,b2,b3,i1);
                              if(this.Keys && this.Keys.packet_handler_class && this.Keys.packet_handler)
                              {
                                 this.Keys.packet_handler_class[this.Keys.packet_handler](new_packet);
                                 send = false;
                              }
                           }
                           catch(eSoft:Error)
                           {
                              this.debug_log("[MAP] Error applying soft map: " + eSoft.message, "WARN");
                              send = true;
                           }
                        }
                     }
                  }
                  var hasMapMods:Boolean = this.replace_wood || this.double_friction_chocolate || this.half_friction_chocolate || this.slipery_ice || this.tramp_force || (this.custom_friction_enabled && this.custom_ground_frictions) || this.disable_nightmode || this.force_dodue || this.custom_background;
                  if(xml && xml.length > 0 && send && hasMapMods)
                  {
                     try
                     {
                        xml = new XML(xml);
                        sNodes = xml..S.S;
                        pElement = xml.P[0];
                        if(this.replace_wood)
                        {
                           for each(sNode in sNodes)
                           {
                              if(sNode.@T == "0" || sNode.@T == "12")
                              {
                                 sNode.@P = sNode.@P.split(",").map(function(param1:String, param2:int, param3:Array):String
                                 {
                                    return param2 == 2 ? "1" : param1;
                                 }).join(",");
                                 sNode.@P = sNode.@P.split(",").map(function(param1:String, param2:int, param3:Array):String
                                 {
                                    return param2 == 3 ? "0.2" : param1;
                                 }).join(",");
                              }
                           }
                        }
                        if(this.double_friction_chocolate || this.half_friction_chocolate)
                        {
                           for each(sNode in sNodes)
                           {
                              if(sNode.@T == "4")
                              {
                                 sNode.@P = sNode.@P.split(",").map(function(param1:String, param2:int, param3:Array):String
                                 {
                                    return param2 == 2 ? (this.double_friction_chocolate ? String(Number(param1) * 2) : String(Number(param1) / 2)) : param1;
                                 }).join(",");
                              }
                           }
                        }
                        if(this.slipery_ice)
                        {
                           for each(sNode in sNodes)
                           {
                              if(sNode.@T == "1")
                              {
                                 sNode.@P = sNode.@P.split(",").map(function(param1:String, param2:int, param3:Array):String
                                 {
                                    return param2 == 3 ? String((parseFloat(param1) == 0.2 ? parseFloat(param1) + 0.05 : parseFloat(param1)).toString()) : param1;
                                 }).join(",");
                              }
                           }
                        }
                        if(this.tramp_force)
                        {
                           for each(sNode in sNodes)
                           {
                              if(sNode.@T == "2")
                              {
                                 sNode.@P = sNode.@P.split(",").map(function(param1:String, param2:int, param3:Array):String
                                 {
                                    return param2 == 3 ? (parseFloat(param1) + 0.1).toString() : param1;
                                 }).join(",");
                              }
                           }
                        }
                        if(this.custom_friction_enabled && this.custom_ground_frictions)
                        {
                           for each(sNode in sNodes)
                           {
                              var gTypeStr:String = String(sNode.@T);
                              if(this.custom_ground_frictions.hasOwnProperty(gTypeStr))
                              {
                                 var targetFrictionVal:String = String(this.custom_ground_frictions[gTypeStr]);
                                 var pStr:String = String(sNode.@P);
                                 var pParts:Array = (pStr && pStr.length > 0) ? pStr.split(",") : ["0","0","0.3","0.2","0","0","0","0"];
                                 while(pParts.length < 4)
                                 {
                                    pParts.push("0");
                                 }
                                 pParts[2] = targetFrictionVal;
                                 sNode.@P = pParts.join(",");
                              }
                           }
                        }
                        if(this.disable_nightmode)
                        {
                           if(pElement && pElement.hasOwnProperty("@N"))
                           {
                              delete pElement.@N;
                           }
                        }
                        if(this.force_dodue)
                        {
                           if(pElement && pElement.hasOwnProperty("@dodue"))
                           {
                              delete pElement.@dodue;
                           }
                        }
                        if(this.custom_background && map_code != 801 && pElement)
                        {
                           if(this.custom_background_id is String)
                           {
                              pElement.@D = this.custom_background_id;
                           }
                           else if(this.custom_background_id == 6969)
                           {
                              if(pElement.hasOwnProperty("@F"))
                              {
                                 delete pElement.@F;
                              }
                           }
                           else
                           {
                              pElement.@F = this.custom_background_id.toString();
                           }
                        }
                        xml = xml.toXMLString().replace(new RegExp(">\\s+<","g"),"><").replace(new RegExp("\\/>(?!\\s)","g")," />");
                        new_xml = new ByteArray();
                        new_xml.writeUTFBytes(xml);
                        new_xml.compress("zlib");
                        new_packet = this.PacketManager.new_map_packet(this.ultra99,idk1,this.current_round_code,new_xml,idk2,idk3,this.reverse_map,b1,b2,b3,i1);
                        this.debug_log("[MAP] Applied custom XML ground mods to map " + this.current_map_code);
                        if(this.Keys && this.Keys.packet_handler_class && this.Keys.packet_handler)
                        {
                           this.Keys.packet_handler_class[this.Keys.packet_handler](new_packet);
                           send = false;
                        }
                     }
                     catch(eMods:Error)
                     {
                        this.debug_log("[MAP] Error in XML map modification: " + eMods.message + ", passing original packet.", "WARN");
                        send = true;
                     }
                  }
                   if(this.Interface)
                   {
                      try
                      {
                         this.Interface.mike39();
                         this.apply_chat_opacity();
                         if(this.current_map_code in this.Keys.maps && this.Interface.del_button && this.Keys.set_button_state)
                         {
                            this.Interface.del_button[this.Keys.set_button_state](true);
                         }
                         if(this.recording || this.self_record)
                         {
                            this.Interface.set_status("rec");
                            this.wraith75();
                         }
                         if(this.insta_death2 && this.Interface["IND_input"] && this.Keys.text_field)
                         {
                            this.insta_death_timeout = setTimeout(this.PacketManager.player_death,Number(this.Interface["IND_input"][this.Keys.text_field].text) * 1000);
                         }
                         if(this.insta_move && this.Interface["INM_input"] && this.Keys.text_field)
                         {
                            this.insta_move_timeout = setTimeout(this.PacketManager.player_move,Number(this.Interface["INM_input"][this.Keys.text_field].text) * 1000);
                         }
                         if(this.insta_win && this.Interface["INW_input"] && this.Keys.text_field)
                         {
                            this.insta_win_timeout = setTimeout(this.PacketManager.player_victory,Number(this.Interface["INW_input"][this.Keys.text_field].text) * 1000);
                         }
                      }
                      catch(eInt2:Error)
                      {
                         this.debug_log("[UI] Warning on map Interface update: " + eInt2.message, "WARN");
                      }
                   }
                   if(this.robot)
                   {
                      stage.addEventListener(Event.ENTER_FRAME,this.PacketManager.play_map);
                      if(this.current_map_code in this.Keys.maps)
                      {
                         if(this.robot_alert)
                         {
                            this.ranger148("RBA_A");
                         }
                      }
                   }
               }
            }
         }
         if(CC == 144)
         {
            packet.readBoolean();
         }
         if(CC == 21)
         {
            packet.readBoolean();
            this.juliet114 = packet.readUTF();
            this.debug_log("[ROOM] Entered room: " + this.juliet114);
            var roomLower2:String = this.juliet114.toLocaleLowerCase();
            this.vortex74 = roomLower2.indexOf("#records") != -1;
            this.zephyr104 = roomLower2.indexOf("bootcamp") != -1;
            this.yonder103 = roomLower2.indexOf("editeur") != -1 || roomLower2.indexOf("editor") != -1;
         }
         if(send)
         {
            try
            {
               _arg1.position = 0;
            }
            catch(ePos:Error) {}
            this.Keys.packet_handler_class[this.Keys.packet_handler](_arg1);
         }
      }
      
      public function check_shaman_radius() : void
      {
         if(this.xeno102)
         {
            this.lima116.visible = true;
            removeChild(this.oscar119);
         }
         else
         {
            this.whiskey49("LO7");
         }
      }
      
      public function delete_active_map_record() : void
      {
         this.moved = false;
         this.record_movements = new Array();
         this.gamma111 = 0;
      }
      
      public function save_movement(param1:Object, param2:String) : void
      {
         if(this.gamma111 == 0)
         {
            this.gamma111 = getTimer();
         }
         this.record_movements.push([param1,param2,getTimer() - this.gamma111]);
         this.gamma111 = getTimer();
      }
      
      public function show_map_preview(param1:*) : void
      {
         var p:ByteArray = new ByteArray();
         p.writeByte(6);
         p.writeUTF("Disney");
         p.writeUTF(this.Keys.translate(param1));
         p.writeInt(0);
         this.Keys.packet_handler_class[this.Keys.packet_handler](this.PacketManager.parse_packet(6,10,p));
      }
      
      public function execute_command(param1:String) : void
      {
         var _loc2_:* = undefined;
         var _local_2:* = null;
         var chatWorked:Boolean = false;
         try
         {
            if(this.Keys && this.Keys.chat_class && this.Keys.chat_instance && this.Keys.chat_container && this.Keys.chat_text_field)
            {
               _local_2 = stage.focus;
               stage.focus = this.Keys.chat_class[this.Keys.chat_instance][this.Keys.chat_container][this.Keys.chat_text_field];
               _loc2_ = this.Keys.chat_class[this.Keys.chat_instance][this.Keys.chat_container][this.Keys.chat_text_field].text;
               this.Keys.chat_class[this.Keys.chat_instance][this.Keys.chat_container][this.Keys.chat_text_field].text = param1;
               this.Keys.chat_class[this.Keys.chat_instance][this.Keys.event_chat_text](new KeyboardEvent(KeyboardEvent.KEY_DOWN,true,false,0,Keyboard.ENTER));
               stage.focus = _local_2;
               this.Keys.chat_class[this.Keys.chat_instance][this.Keys.chat_container][this.Keys.chat_text_field].text = _loc2_;
               chatWorked = true;
            }
         }
         catch(error:Error)
         {
         }
         
         if(!chatWorked)
         {
            try
            {
               var cmdClean:String = (param1.indexOf("/") == 0) ? param1.substring(1) : param1;
               var cmdBytes:ByteArray = new ByteArray();
               cmdBytes.writeUTF(cmdClean);
               if(this.PacketManager)
               {
                  this.PacketManager.send_packet(this.PacketManager.parse_packet(6, 26, cmdBytes), true);
               }
            }
            catch(error2:Error)
            {
            }
         }
      }
      
      public function check_collision_distance(param1:*, param2:*) : *
      {
         var _sender:* = this.whisper101;
         var _local_2:ByteArray;
         var _local_3:int;
         var _local_4:int;
         var _loc3_:* = 0;
         if(param2 == "main")
         {
            _sender = this.whisper101;
            if(this.echo109 == this.delta108 - 1 || this.echo109 > 99)
            {
               _loc3_ = this.delta108;
            }
            else
            {
               _loc3_ = (this.echo109 + 1) % 100;
               this.delta108 = (this.echo109 + 1) % 100;
            }
            this.echo109 = this.delta108;
         }
         if(this.need_to_crypt)
         {
            this.need_to_crypt = false;
            param1.position = 0;
            param1 = this.crypt(_loc3_,param1);
         }
         _local_2 = new ByteArray();
         _local_3 = param1.length;
         _local_4 = _local_3 >>> 7;
         while(_local_4 != 0)
         {
            _local_2.writeByte(_local_3 & 127 | 128);
            _local_3 = _local_4;
            _local_4 >>>= 7;
         }
         _local_2.writeByte(_local_3 & 127);
         _local_2.writeByte(_loc3_);
         _sender.writeBytes(_local_2);
         _sender.writeBytes(param1);
         _sender.flush();
      }
      
      public function simulate_player_key(param1:int = 0, param2:uint = 87) : void
      {
         var _loc3_:Number = 0;
         if(param1 > 0)
         {
            while(_loc3_ <= param1)
            {
               stage.dispatchEvent(new KeyboardEvent(KeyboardEvent.KEY_DOWN,true,false,0,param2));
               _loc3_++;
            }
         }
      }
      
      public function decrypt(param1:*) : ByteArray
      {
         var packetID:int = this.delta108 + 1;
         var keys:Array = this.tiger150(this.tfm[this.Keys.packet_keys_array],"msg");
         var _id:int = 0;
         var _loc2_:ByteArray = new ByteArray();
         var _loc3_:int = 0;
         while(_loc3_ < param1.length - 2)
         {
            _id = (param1.readByte() ^ keys[(packetID + _loc3_) % 20]) & 255;
            _loc2_.writeByte(_id);
            _loc3_++;
         }
         _loc2_.position = 0;
         return _loc2_;
      }
      
      public function crypt(param1:int, param2:*) : ByteArray
      {
         var keys:Array = this.tiger150(this.tfm[this.Keys.packet_keys_array],"msg");
         param2.position = 0;
         var pbytes:ByteArray = new ByteArray();
         pbytes.writeShort(param2.readShort());
         var _loc3_:int = int(keys.length);
         while(param2.bytesAvailable)
         {
            param1 = (1 + param1) % _loc3_;
            pbytes.writeByte(param2.readByte() ^ keys[param1]);
         }
         pbytes.position = 0;
         return pbytes;
      }
      
      public function sort_map_records(param1:Array, param2:String) : Array
      {
         var _loc6_:int = 0;
         var _loc3_:int = param2.length;
         var _loc4_:Array = [];
         var _loc5_:* = 5381;

         _loc6_ = 0;
         while(_loc6_ < 20)
         {
            _loc5_ = (_loc5_ << 5) + _loc5_ + (param1[_loc6_] + param2.charCodeAt(_loc6_ % _loc3_));
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < 20)
         {
            _loc5_ ^= int(_loc5_ << 13);
            _loc5_ = _loc5_ ^ int(_loc5_ << 13) ^ int(_loc5_ >> 17);
            _loc5_ = _loc5_ ^ int(_loc5_ << 13) ^ int(_loc5_ >> 17) ^ int(_loc5_ << 5);
            _loc4_.push(int(_loc5_));
            _loc6_++;
         }
         return _loc4_;
      }
      
      public function send_chat_message(param1:String) : void
      {
         if(this.lima116)
         {
            removeChild(this.lima116);
         }
         this.yankee51.text = "Error: " + this.Keys.translate(param1);
         this.apollo53.graphics.beginFill(16711693);
         this.apollo53.graphics.drawRoundRect(0,0,300,4,2);
         this.apollo53.graphics.endFill();
      }
      
      private function giraffe137(param1:Event) : void
      {
         removeEventListener("enterFrame",this.giraffe137);
         try
         {
            this.tfm.x_proxySteam.x_initialisation(this.quebec121);
         }
         catch(ERREUR:Error)
         {
         }
      }
      
      public function apply_chat_opacity() : void
      {
         try
         {
            var targetAlpha:Number = this.chat_opacity_enabled ? (Number(this.chat_bg_opacity_val) / 100.0) : 1.0;
            
            // Recursive helper to set alpha ONLY on background images/Bitmaps/Shapes, keeping TextFields 100% opaque
            var updateUIAlpha:Function = function(container:DisplayObjectContainer, depth:int = 0):void
            {
               if(!container || depth > 8) return;
               for(var idx:int = 0; idx < container.numChildren; idx++)
               {
                  var item:* = null;
                  try { item = container.getChildAt(idx); } catch(eG:Error) { continue; }
                  if(!item || item == Interface) continue;
                  
                  // 1. Bitmaps (wood texture tiles, background images)
                  if(item is Bitmap)
                  {
                     var globalPoint:flash.geom.Point = item.localToGlobal(new flash.geom.Point(0, 0));
                     if(globalPoint.y >= 300)
                     {
                        item.alpha = targetAlpha;
                     }
                  }
                  // 2. TextFields: ALWAYS keep 100% visible and sharp
                  else if(item is TextField)
                  {
                     item.alpha = 1.0;
                  }
                  // 3. Shape backgrounds or specific chat background movieclips
                  else if(item is Shape)
                  {
                     var gP:flash.geom.Point = item.localToGlobal(new flash.geom.Point(0, 0));
                     if(gP.y >= 300)
                     {
                        item.alpha = targetAlpha;
                     }
                  }
                  // 4. Dive into containers without making the container itself transparent
                  else if(item is DisplayObjectContainer && item != Interface)
                  {
                     var itemName:String = "";
                     try { itemName = item.name || ""; } catch(eN:Error) {}
                     
                     // If it's a specific known background clip
                     if(itemName.indexOf("Fond") != -1 || itemName.indexOf("background") != -1 || itemName.indexOf("Background") != -1)
                     {
                        try { item.alpha = targetAlpha; } catch(eB:Error) {}
                     }
                     else
                     {
                        // Ensure container itself doesn't darken the text
                        try { item.alpha = 1.0; } catch(eC:Error) {}
                     }
                     
                     updateUIAlpha(item as DisplayObjectContainer, depth + 1);
                  }
               }
            };

            // Direct Chat container handling
            if(this.Keys && this.Keys.chat_class && this.Keys.chat_instance && this.Keys.chat_container)
            {
               try
               {
                  var chatCont:* = this.Keys.chat_class[this.Keys.chat_instance][this.Keys.chat_container];
                  if(chatCont && (chatCont is DisplayObjectContainer))
                  {
                     chatCont.alpha = 1.0; // Keep container opaque so text stays crisp
                     
                     if(this.Keys.chat_background && chatCont[this.Keys.chat_background])
                     {
                        try { chatCont[this.Keys.chat_background].alpha = targetAlpha; } catch(eCB:Error) {}
                     }
                     
                     updateUIAlpha(chatCont as DisplayObjectContainer, 0);
                  }
               }
               catch(eCC:Error) {}
            }

            if(this.tfm && (this.tfm is DisplayObjectContainer))
            {
               updateUIAlpha(this.tfm as DisplayObjectContainer, 0);
            }
            if(stage)
            {
               updateUIAlpha(stage, 0);
            }
         }
         catch(e:Error) {}
      }
   }
}

package disney.managers
{
   import disney.core.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   
   public class GroundEditorManager
   {
      public var main_instance:MainClient;
      public var keys_instance:Keys;
      
      public var is_enabled:Boolean = false;
      public var selected_ground:* = null;
      public var selected_ground_index:int = -1;
      public var selected_display_object:DisplayObject = null;
      public var selected_body:* = null;
      public var is_dragging:Boolean = false;
      
      public var drag_offset_x:Number = 0;
      public var drag_offset_y:Number = 0;
      public var current_angle:Number = 0;
      public var original_pos_x:Number = 0;
      public var original_pos_y:Number = 0;
      public var original_angle:Number = 0;
      
      public var prop_x:String = "";
      public var prop_y:String = "";
      public var prop_width:String = "";
      public var prop_height:String = "";
      public var prop_rotation:String = "rotation";
      
      public var map_data_obj:* = null;
      public var grounds_vector:* = null;
      public var ground_bodies:Array = new Array();
      public var last_map_inst:* = null;
      
      public var selection_overlay:Sprite;
      public var debug_text_field:TextField;
      public var debug_lines:Array;

      public function GroundEditorManager(main:MainClient)
      {
         this.main_instance = main;
         this.keys_instance = main.Keys;
         this.debug_lines = new Array();
         this.ground_bodies = new Array();
         
         this.selection_overlay = new Sprite();
         this.selection_overlay.mouseEnabled = false;
         this.selection_overlay.mouseChildren = false;
         
         this.debug_text_field = new TextField();
         this.debug_text_field.autoSize = TextFieldAutoSize.LEFT;
         this.debug_text_field.background = true;
         this.debug_text_field.backgroundColor = 0x80000000;
         this.debug_text_field.textColor = 0x00FFCC;
         this.debug_text_field.defaultTextFormat = new TextFormat("Arial", 11, 0x00FFCC, true);
         this.debug_text_field.x = 10;
         this.debug_text_field.y = 35;
         this.debug_text_field.mouseEnabled = false;
         this.debug_text_field.text = "[Editor de Suelos Activo]";
         this.selection_overlay.addChild(this.debug_text_field);
      }

      public function log_debug(msg:String):void
      {
         var timeStr:String = "[" + new Date().toTimeString().substr(0, 8) + "] ";
         this.debug_lines.unshift(timeStr + msg);
         if(this.debug_lines.length > 14) this.debug_lines.pop();
         this.debug_text_field.text = this.debug_lines.join("\n");
         try { this.main_instance.debug_log("[GROUND_EDITOR] " + msg); } catch(e:Error) {}
      }

      public function set_enabled(enable:Boolean):void
      {
         this.is_enabled = enable;
         
         if(enable)
         {
            if(this.main_instance.stage)
            {
               try { this.main_instance.stage.addChild(this.selection_overlay); } catch(e:Error) {}
               this.main_instance.stage.addEventListener(MouseEvent.MOUSE_DOWN, this.on_mouse_down, true, 999);
               this.main_instance.stage.addEventListener(MouseEvent.MOUSE_UP, this.on_mouse_up, true, 999);
               this.main_instance.stage.addEventListener(MouseEvent.MOUSE_MOVE, this.on_mouse_move, true, 999);
               this.main_instance.stage.addEventListener(MouseEvent.MOUSE_WHEEL, this.on_mouse_wheel, true, 999);
               this.main_instance.stage.addEventListener(KeyboardEvent.KEY_DOWN, this.on_key_down, false, 999);
               this.main_instance.stage.addEventListener(Event.ENTER_FRAME, this.on_enter_frame);
            }
            this.invalidate_cache();
            this.find_and_dump_all_grounds();
         }
         else
         {
            this.clear_selection();
            if(this.main_instance.stage)
            {
               try { this.main_instance.stage.removeChild(this.selection_overlay); } catch(e:Error) {}
               this.main_instance.stage.removeEventListener(MouseEvent.MOUSE_DOWN, this.on_mouse_down, true);
               this.main_instance.stage.removeEventListener(MouseEvent.MOUSE_UP, this.on_mouse_up, true);
               this.main_instance.stage.removeEventListener(MouseEvent.MOUSE_MOVE, this.on_mouse_move, true);
               this.main_instance.stage.removeEventListener(MouseEvent.MOUSE_WHEEL, this.on_mouse_wheel, true);
               this.main_instance.stage.removeEventListener(KeyboardEvent.KEY_DOWN, this.on_key_down, false);
               this.main_instance.stage.removeEventListener(Event.ENTER_FRAME, this.on_enter_frame);
            }
            this.log_debug("MODO DESACTIVADO");
         }
      }

      public function invalidate_cache():void
      {
         this.grounds_vector = null;
         this.map_data_obj = null;
         this.last_map_inst = null;
         this.ground_bodies = new Array();
         this.clear_selection();
         this.prop_x = "";
         this.prop_y = "";
         this.prop_width = "";
         this.prop_height = "";
         this.prop_rotation = "rotation";
      }

      public function get_prop_val(obj:*, propName:String, defaultVal:Number = 0):Number
      {
         if(obj == null || propName == "") return defaultVal;
         try
         {
            var v:* = obj[propName];
            if(v != null && !isNaN(Number(v))) return Number(v);
         }
         catch(e:Error) {}
         return defaultVal;
      }

      public function set_prop_val(obj:*, propName:String, val:*):void
      {
         if(obj == null || propName == "") return;
         try { obj[propName] = val; } catch(e:Error) {}
      }

      public function get_active_map_instance():*
      {
         var kObj:Keys = this.keys_instance;
         if(!kObj) return null;
         try
         {
            var mapCls:* = kObj.map_class || (kObj.map_class_name ? kObj.get_class(kObj.map_class_name) : null);
            if(mapCls != null && kObj.map_instance && mapCls[kObj.map_instance] != null)
               return mapCls[kObj.map_instance];
         }
         catch(e:Error) {}
         return null;
      }

      // ===== LOAD PROPS FROM KEYS =====
      public function load_ground_properties():void
      {
         var kObj:Keys = this.keys_instance;
         if(kObj != null)
         {
            if(kObj.ground_x) this.prop_x = kObj.ground_x;
            if(kObj.ground_y) this.prop_y = kObj.ground_y;
            if(kObj.ground_width) this.prop_width = kObj.ground_width;
            if(kObj.ground_height) this.prop_height = kObj.ground_height;
            if(kObj.ground_rotation) this.prop_rotation = kObj.ground_rotation;
         }
         this.log_debug("PROPS -> X:" + (this.prop_x != "" ? "OK" : "NO") + " Y:" + (this.prop_y != "" ? "OK" : "NO") + " W:" + (this.prop_width != "" ? "OK" : "NO") + " H:" + (this.prop_height != "" ? "OK" : "NO"));
      }

      // ===== FIND ALL GROUNDS & SCAN THEIR BODIES =====
      public function find_and_dump_all_grounds():*
      {
         var mapInst:* = this.get_active_map_instance();
         if(mapInst == null)
         {
            this.log_debug("[ERR] mapInst es nulo");
            return null;
         }
         
         if(this.last_map_inst != null && this.last_map_inst != mapInst)
         {
            this.log_debug("Mapa cambiado, re-escaneando...");
            this.invalidate_cache();
         }
         this.last_map_inst = mapInst;
         
         var kObj:Keys = this.keys_instance;
         this.load_ground_properties();
         this.ground_bodies = new Array();

         try
         {
            var mapXml:XML = describeType(mapInst);
            var varList:XMLList = mapXml.variable;
            var candidateVecs:Array = new Array();
            var targetClass:String = kObj ? (kObj.ground_class_name || "") : "";
            var bodyClass:String = kObj ? (kObj.b2body_class_name || "") : "";
            
            for(var i:int = 0; i < varList.length(); i++)
            {
               var vName:String = varList[i].@name;
               var vType:String = varList[i].@type;
               
               if(vType.indexOf("flash.") == -1 && vType.indexOf("int") == -1 && vType.indexOf("Boolean") == -1 && vType.indexOf("Number") == -1 && vType.indexOf("Vector") == -1 && vType.indexOf("Array") == -1)
               {
                  var innerObj:* = mapInst[vName];
                  if(innerObj != null && typeof innerObj == "object")
                  {
                     var innerXml:XML = describeType(innerObj);
                     var iVarList:XMLList = innerXml.variable;
                     
                     for(var j:int = 0; j < iVarList.length(); j++)
                     {
                        var ivName:String = iVarList[j].@name;
                        var ivType:String = iVarList[j].@type;
                        
                        if(ivType.indexOf("Vector") != -1)
                        {
                           var iVec:* = innerObj[ivName];
                           if(iVec != null && iVec.length > 0 && iVec[0] != null)
                           {
                              var elemXml:XML = describeType(iVec[0]);
                              var elemName:String = String(elemXml.@name);
                              var hasTargetClass:Boolean = (targetClass != "" && elemName.indexOf(targetClass) != -1);
                              var hasPropX:Boolean = (this.prop_x != "" && elemXml.variable.(@name == this.prop_x).length() > 0);
                              var hasCouleur:Boolean = (elemXml.variable.(@name == "couleur").length() > 0);
                              
                              if(hasTargetClass || hasPropX || hasCouleur)
                              {
                                 candidateVecs.push({
                                    "vec": iVec, "len": iVec.length,
                                    "name": ivName, "owner": innerObj, "elemXml": elemXml,
                                    "isExact": hasTargetClass || hasPropX
                                 });
                              }
                           }
                        }
                     }
                  }
               }
            }
            
            // Also scan all collections on mapInst directly for ground objects containing b2Body
            var handlerBodies:Array = new Array();
            for(var mI:int = 0; mI < varList.length(); mI++)
            {
               var mName:String = varList[mI].@name;
               var mVal:* = mapInst[mName];
               if(mVal != null)
               {
                  if(mVal is Array || (mVal.hasOwnProperty("length") && mVal.length is int))
                  {
                     for(var aI:int = 0; aI < mVal.length; aI++)
                     {
                        var itemObj:* = mVal[aI];
                        if(itemObj != null)
                        {
                           var bObj:* = this.extract_body_from_object(itemObj, bodyClass);
                           if(bObj != null) handlerBodies.push(bObj);
                        }
                     }
                  }
                  else if(mVal is Dictionary)
                  {
                     for each(var dItem:* in mVal)
                     {
                        if(dItem != null)
                        {
                           var dB:* = this.extract_body_from_object(dItem, bodyClass);
                           if(dB != null) handlerBodies.push(dB);
                        }
                     }
                  }
               }
            }
            
            if(candidateVecs.length > 0)
            {
               var chosen:Object = candidateVecs[0];
               for each(var cand:Object in candidateVecs)
               {
                  if(cand.isExact && !chosen.isExact) chosen = cand;
                  else if(cand.isExact == chosen.isExact && cand.len > chosen.len) chosen = cand;
               }
               
               this.map_data_obj = chosen.owner;
               this.grounds_vector = chosen.vec;
               
               this.log_debug("[SUCCESS] SUELOS: " + chosen.len + " | Bodies hallados: " + handlerBodies.length);
               
               for(var k:int = 0; k < chosen.len; k++)
               {
                  var gItem:* = chosen.vec[k];
                  if(gItem != null)
                  {
                     var ix:Number = this.get_prop_val(gItem, this.prop_x, 0);
                     var iy:Number = this.get_prop_val(gItem, this.prop_y, 0);
                     var iw:Number = this.get_prop_val(gItem, this.prop_width, 120);
                     var ih:Number = this.get_prop_val(gItem, this.prop_height, 24);
                     var disp:DisplayObject = this.get_individual_ground_display(k, ix, iy);
                     
                     var foundBody:* = this.extract_body_from_object(gItem, bodyClass);
                     if(foundBody == null && k < handlerBodies.length) foundBody = handlerBodies[k];
                     this.ground_bodies[k] = foundBody;
                     
                     this.log_debug("Suelo #" + (k + 1) + " -> (" + int(ix) + "," + int(iy) + ") Disp:" + (disp != null ? "OK" : "NO") + " Body:" + (foundBody != null ? "OK" : "NO"));
                  }
               }
               
               return chosen.vec;
            }
            else
            {
               this.log_debug("No se encontraron vectores de suelos");
            }
         }
         catch(e:Error) { this.log_debug("[ERR SCAN] " + e.message); }
         return null;
      }

      public function extract_body_from_object(obj:*, bodyClass:String):*
      {
         if(obj == null || typeof obj != "object") return null;
         try
         {
            var xObj:XML = describeType(obj);
            for each(var vNode:XML in xObj.variable)
            {
               var vType:String = vNode.@type;
               if(bodyClass != "" && vType.indexOf(bodyClass) != -1)
               {
                  var b:* = obj[vNode.@name];
                  if(b != null) return b;
               }
            }
         }
         catch(e:Error) {}
         return null;
      }

      // ===== LOCATE GROUND DISPLAY OBJECT =====
      public function get_individual_ground_display(groundIdx:int, gx:Number, gy:Number):DisplayObject
      {
         var mapInst:* = this.get_active_map_instance();
         if(mapInst == null) return null;
         
         try
         {
            var mapXml:XML = describeType(mapInst);
            for each(var vNode:XML in mapXml.variable)
            {
               var vType:String = vNode.@type;
               if(vType.indexOf("Sprite") != -1 || vType.indexOf("DisplayObjectContainer") != -1 || vType.indexOf("MovieClip") != -1)
               {
                  var vVal:* = null;
                  try { vVal = mapInst[vNode.@name]; } catch(eV:Error) {}
                  if(vVal is DisplayObjectContainer && vVal != mapInst && !(vVal is Stage))
                  {
                     var cont:DisplayObjectContainer = vVal as DisplayObjectContainer;
                     if(cont.numChildren > 0)
                     {
                        for(var i:int = 0; i < cont.numChildren; i++)
                        {
                           var elem:DisplayObject = cont.getChildAt(i);
                           if(elem != null)
                           {
                              if(Math.abs(elem.x - gx) <= 30 && Math.abs(elem.y - gy) <= 30)
                              {
                                 return elem;
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         catch(e:Error) {}
         return null;
      }

      // ===== DIRECT Box2D BODY POSITIONING =====
      public function update_ground_physics(g:*, gx:Number, gy:Number, gw:Number, gh:Number, angleRad:Number):Boolean
      {
         var kObj:Keys = this.keys_instance;
         var body:* = (this.selected_ground_index >= 0 && this.selected_ground_index < this.ground_bodies.length) ? this.ground_bodies[this.selected_ground_index] : null;
         if(body == null) body = this.extract_body_from_object(g, kObj.b2body_class_name || "");
         
         if(body != null && kObj != null)
         {
            try
            {
               var vecCls:Class = kObj.get_class(kObj.b2vec2);
               var posVec:* = (vecCls != null) ? new vecCls(gx / 30.0, gy / 30.0) : null;
               
               // 1. Move b2Body transform
               var setTrans:String = kObj.body_set_transform || "";
               if(setTrans != "" && body[setTrans] is Function && posVec != null)
               {
                  body[setTrans](posVec, angleRad);
                  this.log_debug("[PHYS SUCCESS] Body movido via SetTransform a (" + int(gx) + ", " + int(gy) + ")");
               }
               else
               {
                  // Try SetPositionAndAngle / SetPosition
                  var bXml:XML = describeType(body);
                  var moved:Boolean = false;
                  for each(var mNode:XML in bXml.method)
                  {
                     var mName:String = mNode.@name;
                     var pList:XMLList = mNode.parameter;
                     if(pList.length() == 2 && pList[0].@type == "Number" && pList[1].@type == "Number")
                     {
                        try {
                           body[mName](gx / 30.0, gy / 30.0);
                           moved = true;
                        } catch(e1:Error) {}
                     }
                     else if(pList.length() == 1 && posVec != null && pList[0].@type.indexOf("b2Vec2") != -1)
                     {
                        try {
                           body[mName](posVec);
                           moved = true;
                        } catch(e2:Error) {}
                     }
                  }
                  if(moved) this.log_debug("[PHYS SUCCESS] Body movido a (" + int(gx) + ", " + int(gy) + ")");
               }
               
               // 2. Set awake
               if(kObj.body_set_awake && body[kObj.body_set_awake] is Function)
               {
                  try { body[kObj.body_set_awake](true); } catch(eA:Error) {}
               }
               
               // 3. Wake up player
               if(this.main_instance.tfm && this.main_instance.tfm[kObj.player])
               {
                  var p:* = this.main_instance.tfm[kObj.player];
                  if(p != null && p[kObj.player_physics] && kObj.body_set_awake && p[kObj.player_physics][kObj.body_set_awake] is Function)
                  {
                     p[kObj.player_physics][kObj.body_set_awake](true);
                  }
               }
               
               this.original_pos_x = gx;
               this.original_pos_y = gy;
               return true;
            }
            catch(eB:Error) { this.log_debug("[PHYS ERR] " + eB.message); }
         }
         else
         {
            this.log_debug("[PHYS WARN] Body nulo para suelo #" + (this.selected_ground_index + 1));
         }
         
         return false;
      }

      // ===== MOUSE HANDLERS =====
      public function on_mouse_down(e:MouseEvent):void
      {
         if(!this.is_enabled || !this.main_instance.stage) return;
         
         var stageX:Number = this.main_instance.stage.mouseX;
         var stageY:Number = this.main_instance.stage.mouseY;
         
         var currentMap:* = this.get_active_map_instance();
         if(currentMap != this.last_map_inst)
         {
            this.invalidate_cache();
            this.find_and_dump_all_grounds();
         }
         
         var grounds:* = this.grounds_vector;
         if(grounds == null || grounds.length == 0)
         {
            grounds = this.find_and_dump_all_grounds();
         }
         if(grounds == null || grounds.length == 0)
         {
            this.log_debug("No se encontraron suelos.");
            return;
         }
         
         this.log_debug("Clic en (" + int(stageX) + ", " + int(stageY) + ") buscando...");
         
         for(var i:int = 0; i < grounds.length; i++)
         {
            var g:* = grounds[i];
            if(g == null) continue;
            
            var gx:Number = this.get_prop_val(g, this.prop_x, 0);
            var gy:Number = this.get_prop_val(g, this.prop_y, 0);
            var gw:Number = this.get_prop_val(g, this.prop_width, 120);
            var gh:Number = this.get_prop_val(g, this.prop_height, 24);
            if(gw <= 0) gw = 120;
            if(gh <= 0) gh = 24;
            
            var deg:Number = this.get_prop_val(g, this.prop_rotation, 0);
            var angleRad:Number = deg * (Math.PI / 180.0);
            var cosA:Number = Math.cos(-angleRad);
            var sinA:Number = Math.sin(-angleRad);
            var localX:Number = cosA * (stageX - gx) - sinA * (stageY - gy);
            var localY:Number = sinA * (stageX - gx) + cosA * (stageY - gy);
            
            if(Math.abs(localX) <= (gw / 2.0 + 20) && Math.abs(localY) <= (gh / 2.0 + 20))
            {
               this.selected_ground = g;
               this.selected_ground_index = i;
               this.is_dragging = true;
               
               this.drag_offset_x = gx - stageX;
               this.drag_offset_y = gy - stageY;
               this.original_pos_x = gx;
               this.original_pos_y = gy;
               this.original_angle = angleRad;
               this.current_angle = angleRad;
               
               this.selected_display_object = this.get_individual_ground_display(i, gx, gy);
               this.selected_body = (i < this.ground_bodies.length) ? this.ground_bodies[i] : null;
               
               this.log_debug("SELECCIONADO: #" + (i + 1) + " (" + int(gw) + "x" + int(gh) + ") Body:" + (this.selected_body != null ? "OK" : "NO"));
               e.stopImmediatePropagation();
               return;
            }
         }
         
         this.log_debug("Clic fuera de suelos (" + int(stageX) + ", " + int(stageY) + ")");
         this.clear_selection();
      }

      public function on_mouse_up(e:MouseEvent):void
      {
         if(this.is_dragging && this.selected_ground != null)
         {
            var fx:Number = this.get_prop_val(this.selected_ground, this.prop_x, this.original_pos_x);
            var fy:Number = this.get_prop_val(this.selected_ground, this.prop_y, this.original_pos_y);
            var fw:Number = this.get_prop_val(this.selected_ground, this.prop_width, 120);
            var fh:Number = this.get_prop_val(this.selected_ground, this.prop_height, 24);
            if(fw <= 0) fw = 120; if(fh <= 0) fh = 24;
            
            this.update_ground_physics(this.selected_ground, fx, fy, fw, fh, this.current_angle);
            this.log_debug("Suelo fijado en (" + int(fx) + ", " + int(fy) + ")");
         }
         this.is_dragging = false;
      }

      public function on_mouse_move(e:MouseEvent):void
      {
         if(!this.is_enabled || !this.is_dragging || this.selected_ground == null) return;
         
         var targetX:Number = this.main_instance.stage.mouseX + this.drag_offset_x;
         var targetY:Number = this.main_instance.stage.mouseY + this.drag_offset_y;
         
         this.set_prop_val(this.selected_ground, this.prop_x, int(targetX));
         this.set_prop_val(this.selected_ground, this.prop_y, int(targetY));
         
         if(this.selected_display_object != null)
         {
            try { this.selected_display_object.x = targetX; this.selected_display_object.y = targetY; } catch(eS:Error) {}
         }
         
         e.stopImmediatePropagation();
      }

      public function on_mouse_wheel(e:MouseEvent):void
      {
         if(!this.is_enabled || this.selected_ground == null) return;
         
         var deltaAngle:Number = (e.delta > 0 ? 5 : -5);
         var currentDeg:Number = this.get_prop_val(this.selected_ground, this.prop_rotation, 0) + deltaAngle;
         this.set_prop_val(this.selected_ground, this.prop_rotation, currentDeg);
         this.current_angle = currentDeg * (Math.PI / 180.0);
         
         if(this.selected_display_object != null)
         {
            try { this.selected_display_object.rotation = currentDeg; } catch(eS:Error) {}
         }
         
         var gx:Number = this.get_prop_val(this.selected_ground, this.prop_x, this.original_pos_x);
         var gy:Number = this.get_prop_val(this.selected_ground, this.prop_y, this.original_pos_y);
         var gw:Number = this.get_prop_val(this.selected_ground, this.prop_width, 120);
         var gh:Number = this.get_prop_val(this.selected_ground, this.prop_height, 24);
         if(gw <= 0) gw = 120; if(gh <= 0) gh = 24;
         
         this.update_ground_physics(this.selected_ground, gx, gy, gw, gh, this.current_angle);
         this.log_debug("Rotación: " + int(currentDeg) + "°");
         e.stopImmediatePropagation();
      }

      public function on_key_down(e:KeyboardEvent):void
      {
         if(!this.is_enabled || this.selected_ground == null) return;
         
         var step:Number = e.shiftKey ? 10 : (e.ctrlKey ? 0.5 : 1);
         var gx:Number = this.get_prop_val(this.selected_ground, this.prop_x, this.original_pos_x);
         var gy:Number = this.get_prop_val(this.selected_ground, this.prop_y, this.original_pos_y);
         var gw:Number = this.get_prop_val(this.selected_ground, this.prop_width, 120);
         var gh:Number = this.get_prop_val(this.selected_ground, this.prop_height, 24);
         if(gw <= 0) gw = 120; if(gh <= 0) gh = 24;
         
         if(e.keyCode == Keyboard.LEFT)
         {
            gx -= step; this.set_prop_val(this.selected_ground, this.prop_x, int(gx));
            if(this.selected_display_object) try { this.selected_display_object.x = gx; } catch(e1:Error) {}
            this.update_ground_physics(this.selected_ground, gx, gy, gw, gh, this.current_angle);
         }
         else if(e.keyCode == Keyboard.RIGHT)
         {
            gx += step; this.set_prop_val(this.selected_ground, this.prop_x, int(gx));
            if(this.selected_display_object) try { this.selected_display_object.x = gx; } catch(e3:Error) {}
            this.update_ground_physics(this.selected_ground, gx, gy, gw, gh, this.current_angle);
         }
         else if(e.keyCode == Keyboard.UP)
         {
            gy -= step; this.set_prop_val(this.selected_ground, this.prop_y, int(gy));
            if(this.selected_display_object) try { this.selected_display_object.y = gy; } catch(e5:Error) {}
            this.update_ground_physics(this.selected_ground, gx, gy, gw, gh, this.current_angle);
         }
         else if(e.keyCode == Keyboard.DOWN)
         {
            gy += step; this.set_prop_val(this.selected_ground, this.prop_y, int(gy));
            if(this.selected_display_object) try { this.selected_display_object.y = gy; } catch(e7:Error) {}
            this.update_ground_physics(this.selected_ground, gx, gy, gw, gh, this.current_angle);
         }
         else if(e.keyCode == Keyboard.R)
         {
            var degR:Number = this.get_prop_val(this.selected_ground, this.prop_rotation, 0) + 5;
            this.set_prop_val(this.selected_ground, this.prop_rotation, degR);
            this.current_angle = degR * (Math.PI / 180.0);
            if(this.selected_display_object) try { this.selected_display_object.rotation = degR; } catch(e9:Error) {}
            this.update_ground_physics(this.selected_ground, gx, gy, gw, gh, this.current_angle);
         }
         else if(e.keyCode == Keyboard.E)
         {
            var degE:Number = this.get_prop_val(this.selected_ground, this.prop_rotation, 0) - 5;
            this.set_prop_val(this.selected_ground, this.prop_rotation, degE);
            this.current_angle = degE * (Math.PI / 180.0);
            if(this.selected_display_object) try { this.selected_display_object.rotation = degE; } catch(e11:Error) {}
            this.update_ground_physics(this.selected_ground, gx, gy, gw, gh, this.current_angle);
         }
         else if(e.keyCode == Keyboard.DELETE || e.keyCode == Keyboard.BACKSPACE)
         {
            this.set_prop_val(this.selected_ground, this.prop_x, -5000);
            this.set_prop_val(this.selected_ground, this.prop_y, -5000);
            if(this.selected_display_object) try { this.selected_display_object.visible = false; } catch(e13:Error) {}
            this.update_ground_physics(this.selected_ground, -5000, -5000, gw, gh, 0);
            this.log_debug("Suelo eliminado");
            this.clear_selection();
         }
      }

      public function on_enter_frame(e:Event):void
      {
         if(!this.is_enabled || this.selected_ground == null)
         {
            this.selection_overlay.graphics.clear();
            return;
         }
         this.draw_selection_overlay();
      }

      public function clear_selection():void
      {
         this.selected_ground = null;
         this.selected_ground_index = -1;
         this.selected_display_object = null;
         this.selected_body = null;
         this.is_dragging = false;
         this.selection_overlay.graphics.clear();
      }

      public function draw_selection_overlay():void
      {
         this.selection_overlay.graphics.clear();
         if(this.selected_ground == null) return;
         try
         {
            var gx:Number = this.get_prop_val(this.selected_ground, this.prop_x, this.original_pos_x);
            var gy:Number = this.get_prop_val(this.selected_ground, this.prop_y, this.original_pos_y);
            var gw:Number = this.get_prop_val(this.selected_ground, this.prop_width, 120);
            var gh:Number = this.get_prop_val(this.selected_ground, this.prop_height, 24);
            if(gw <= 0) gw = 120; if(gh <= 0) gh = 24;
            
            var deg:Number = this.get_prop_val(this.selected_ground, this.prop_rotation, 0);
            var angleRad:Number = deg * (Math.PI / 180.0);
            var mat:Matrix = new Matrix();
            mat.rotate(angleRad);
            mat.translate(gx, gy);
            
            var halfW:Number = gw / 2.0 + 2;
            var halfH:Number = gh / 2.0 + 2;
            var p1:Point = mat.transformPoint(new Point(-halfW, -halfH));
            var p2:Point = mat.transformPoint(new Point(halfW, -halfH));
            var p3:Point = mat.transformPoint(new Point(halfW, halfH));
            var p4:Point = mat.transformPoint(new Point(-halfW, halfH));
            
            // Semi-transparent highlight
            this.selection_overlay.graphics.beginFill(0x00FFCC, 0.25);
            this.selection_overlay.graphics.lineStyle(2, 0x00FFCC, 0.95);
            this.selection_overlay.graphics.moveTo(p1.x, p1.y);
            this.selection_overlay.graphics.lineTo(p2.x, p2.y);
            this.selection_overlay.graphics.lineTo(p3.x, p3.y);
            this.selection_overlay.graphics.lineTo(p4.x, p4.y);
            this.selection_overlay.graphics.lineTo(p1.x, p1.y);
            this.selection_overlay.graphics.endFill();
            
            // Corner handles
            this.selection_overlay.graphics.beginFill(0x00FFCC, 1.0);
            this.selection_overlay.graphics.drawCircle(p1.x, p1.y, 4);
            this.selection_overlay.graphics.drawCircle(p2.x, p2.y, 4);
            this.selection_overlay.graphics.drawCircle(p3.x, p3.y, 4);
            this.selection_overlay.graphics.drawCircle(p4.x, p4.y, 4);
            this.selection_overlay.graphics.endFill();
         }
         catch(eDraw:Error) {}
      }
   }
}
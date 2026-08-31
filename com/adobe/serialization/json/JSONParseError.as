package com.adobe.serialization.json
{
   import disney.core.*;
   import disney.ui.*;
   import disney.gfx.*;;
   
   public class JSONParseError extends Error
   {
       
      
      private var xenon154:int;
      
      private var _text:String;
      
      public function JSONParseError(param1:String = "", param2:int = 0, param3:String = "")
      {
         super(param1);
         name = "JSONParseError";
         this.xenon154 = param2;
         this._text = param3;
      }
      
      public function get yacht155() : int
      {
         return this.xenon154;
      }
      
      public function get text() : String
      {
         return this._text;
      }
   }
}

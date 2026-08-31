package com.adobe.serialization.json
{
   import disney.core.*;
   import disney.ui.*;
   import disney.gfx.*;;
   
   public final class JSONHelper
   {
       
      
      public function JSONHelper()
      {
         super();
      }
      
      public static function encode(param1:Object) : String
      {
         return new JSONEncoder(param1).getString();
      }
      
      public static function decode(param1:String, param2:Boolean = true) : *
      {
         return new JSONDecoder(param1,param2).getValue();
      }
   }
}

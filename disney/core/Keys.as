package disney.core
{
   import com.adobe.serialization.json.*;
   import com.hurlant.util.*;
   import flash.display.*;
   import flash.events.*;
   import flash.net.*;
   import flash.system.*;
   import flash.utils.*;
   
   public dynamic class Keys
   {
       
      
      public var main_instance:MainClient;
      
      public var app_domain:LoaderInfo;
      
      public var maps_len:uint = 0;
      
      public var soft_len:uint = 0;
      
      public var sierra45:String = "INSERT";
      
      public var maps:Array;
      
      public var locales:Object;
      
   
      public function uniform47(e:Event):void { this.on_keys_loaded(e); }
      public function tango46(e:ProgressEvent):void { this.on_keys_progress(e); }
      public function zulu52(e:Event):void { this.on_maps_loaded(e); }
      public function cascade55(e:Event):void { this.on_config_loaded(e); }
      public function dynamo56(e:Event):void { this.on_soft_loaded(e); }
      public function beacon54(s:String):Object { return this.parse_map_records(s); }

      public function Keys()
      {
         this.main_instance = MainClient.instance;
         this.maps = new Array();
         this.locales = {
            ("en"):{
               ("LO1"):"Getting {}...",
               ("LO2"):"Loading...",
               ("LO3"):"Downloading the Game...",
               ("LO4"):"Initializing the Game...",
               ("LO5"):"Initializing Classes...",
               ("LO6"):"Injecting...",
               ("LO7"):"Adobe not supported",
               ("LO8"):"Connection failed to server",
               ("LO9"):"Not connected",
               ("farm"):"Farm",
               ("general"):"General",
               ("grounds"):"Grounds",
               ("settings"):"Settings",
               ("visuals"):"Visuals",
               ("misc"):"Misc",
               ("P1"):"No",
               ("P2"):"Yes",
               ("CEM"):"Change emote (C)",
               ("CEM_0"):"Dance",
               ("CEM_1"):"Laugh",
               ("CEM_2"):"Cry",
               ("CEM_3"):"Kiss",
               ("CEM_4"):"Angry",
               ("CEM_5"):"Clap",
               ("CEM_6"):"Sleep",
               ("CEM_7"):"Facepaw",
               ("CEM_8"):"Sit",
               ("AEM"):"Auto emoji",
               ("AEM_0"):"1",
               ("AEM_1"):"2",
               ("AEM_2"):"3",
               ("AEM_3"):"4",
               ("AEM_4"):"5",
               ("AEM_5"):"6",
               ("AEM_6"):"7",
               ("AEM_7"):"8",
               ("AEM_8"):"9",
               ("AEM_9"):"10",
               ("INW"):"Auto Win",
               ("IND"):"Auto Die",
               ("INM"):"Auto Move",
               ("PL2"):"Legit Pulo",
               ("PL2_D"):"Slighty reduce the jump delay",
               ("SMS"):"Legit Move Faster",
               ("SMS_D"):"The player moves faster by 1%",
               ("LRM"):"Legit Reduce Mass",
               ("LRM_D"):"Reduces the player mass by 1%",
               ("LV"):"Leve",
               ("LV_D"):"Unlocks the game fps giving more smooth experience",
               ("PRV"):"Map timers",
               ("PRV_D"):"Predict the map timers of the room u were in",
               ("SVB"):"Save config",
               ("SVB_D"):"Config Saved!",
               ("PL"):"Pulo",
               ("PL_D"):"0 Delay on jump.",
               ("JMS"):"Legit Jump Higher",
               ("JMS_D"):"The player jumps 1% more than a normal player.",
               ("NOG"):"No gravity",
               ("NOG_D"):"There will be no gravity when the player will jump.",
               ("FAB"):"Attract mouse to ground",
               ("FAB_D"):"The player will fall faster and faster in every second.",
               ("ROB"):"Robot",
               ("ROB_D"):"An robot who plays instead of you, stop it using WASD/Arrows",
               ("ROB_ST"):"Status",
               ("ROB_idle"):"Nothing to do",
               ("ROB_wait"):"Saving..",
               ("ROB_rec"):"Recording",
               ("ROB_err"):"Error",
               ("ROB_err1"):"Error (invalid token)",
               ("ROB_pp"):"Do u want to join the room?",
               ("ROB_time"):"Time: {0}s",
               ("ROB_ls"):"List of Maps",
               ("SRB"):"Self-Record",
               ("SRB_D"):"Record yourself in public rooms, you will be noticed with a popup if you want to save it or no",
               ("SRB_pp"):"Do you want to save this record? Old: {0}s, New: {1}s",
               ("RBA"):"Robot Alert",
               ("RBA_D"):"Alert u in the chat if the robot has this map",
               ("RBA_A"):"This map is in the robot database",
               ("CRR"):"Change RC room on hotkey",
               ("CRR_D"):"Change to a random racing room on the hotkey u preset",
               ("RPC"):"Discord Status",
               ("RPC_D"):"Set a discord status of current room",
               ("CSP"):"Custom Shop",
               ("CSP_D"):"Unlimited cheese/fraises in the shop, only visual",
               ("UAT"):"Unlock all titles",
               ("UAT_D"):"Get all titles on profile, only visual",
               ("CBO"):"Chat Opacity",
               ("CBO_D"):"Change the opacity of the chat wooden background",
               ("CBO_0"):"0% (Invisible)",
               ("CBO_1"):"10%",
               ("CBO_2"):"20%",
               ("CBO_3"):"30%",
               ("CBO_4"):"50%",
               ("CBO_5"):"70%",
               ("CBO_6"):"90%",
               ("MA"):"Macro",
               ("MA_0"):"Super Light",
               ("MA_1"):"Light",
               ("MA_2"):"Normal",
               ("MA_3"):"Aggressive",
               ("MA_4"):"Super Aggressive",
               ("MA_5"):"Hacker",
               ("CBD"):"Custom background",
               ("CBD_0"):"None",
               ("CBD_1"):"Daylight",
               ("CBD_2"):"Full moon",
               ("CBD_3"):"Halloween",
               ("CBD_4"):"Storm clouds",
               ("CBD_5"):"Storm clouds 2",
               ("CBD_6"):"Light",
               ("CBD_7"):"Sport",
               ("CBD_8"):"Class",
               ("CBD_9"):"Greek",
               ("SMC"):"Soft Mode",
               ("SMC_D"):"Let you put a custom map on desired maps",
               ("DNM"):"Disable Night mode",
               ("DNM_D"):"Removes the blackscreen on maps where there is night mode (Vanilla/1)",
               ("DFD"):"Disable Dodue",
               ("DFD_D"):"Disable Dodue (triple cheese) where it supports it",
               ("RWD"):"Replace Wood with Honey",
               ("RWD_D"):"Replaces the Wood grip with Honey grip, doesn't work until next round",
               ("RIC"):"Slippery Ice",
               ("RIC_D"):"Adds more friction to the ice",
               ("DFC"):"Double Friction on Chocolate",
               ("DFC_D"):"Doubles the friction on the chocolate grounds",
               ("HFC"):"Half Friction on Chocolate",
               ("HFC_D"):"Makes the chocolate on the map with half of its original friction",
               ("RTR"):"Velocity Trampoline",
               ("RTR_D"):"Adds more velocity to the trampoline",
               ("LEG"):"Live Ground Editor",
               ("LEG_D"):"Drag, move, rotate and convert any map ground in real time (Click+Drag, R to rotate, 1-8 change type, Del to remove)",
               ("CGF"):"Ground Friction Manager",
               ("CGF_D"):"Open the real-time ground friction manager window",
               ("CGF_TITLE"):"Ground Friction Manager",
               ("CGF_APPLY"):"APPLY",
               ("CGF_RESET"):"RESET",
               ("CGF_SLIDE"):"SUPER SLIDE",
               ("CGF_GRIP"):"MAX GRIP",
               ("WA0"):"Window align",
               ("AL0"):"Center",
               ("AL1"):"Bottom",
               ("AL2"):"Bottom left",
               ("AL3"):"Bottom right",
               ("AL4"):"Left",
               ("AL5"):"Right",
               ("AL6"):"Top",
               ("AL7"):"Top left",
               ("AL8"):"Top right"
            },
            ("es"):{
                ("LEG"):"Editor de Suelos en Vivo",
                ("LEG_D"):"Arrastra, mueve, rota y convierte cualquier suelo del mapa en tiempo real (Clic+Arrastre, R rotar, 1-8 tipo, Supr eliminar)",
                ("CGF"):"Gestor de Fricción",
               ("CGF_D"):"Abre la ventana para cambiar la fricción de cada suelo en tiempo real",
               ("CGF_TITLE"):"Gestor de Fricción de Suelos",
               ("CGF_APPLY"):"APLICAR",
               ("CGF_RESET"):"RESTABLECER",
               ("CGF_SLIDE"):"DESLIZAMIENTO TOTAL",
               ("CGF_GRIP"):"AGARRE TOTAL",
               ("WA0"):"Alineación de Ventana",
               ("AL0"):"Centro",
               ("AL1"):"Inferior",
               ("AL2"):"Inferior izquierdo",
               ("AL3"):"Inferior derecho",
               ("AL4"):"Izquierda",
               ("AL5"):"Derecha",
               ("AL6"):"Superior",
               ("AL7"):"Superior izquierdo",
               ("AL8"):"Superior derecho"
            },
            ("pt"):{
               ("WA0"):"Alinhamento",
               ("AL0"):"Centro",
               ("AL1"):"Inferior",
               ("AL2"):"Inferior esquerdo",
               ("AL3"):"Inferior direito",
               ("AL4"):"Esquerdo",
               ("AL5"):"Direito",
               ("AL6"):"Superior",
               ("AL7"):"Superior esquerdo",
               ("AL8"):"Superior direito"
            },
            ("ro"):{},
            ("fr"):{
               ("LO1"):"Récupération {}...",
               ("LO2"):"Chargement...",
               ("LO3"):"Téléchargement du jeu...",
               ("LO4"):"Initialisation du jeu...",
               ("LO5"):"Initialisation des classes...",
               ("LO6"):"Injection...",
               ("LO7"):"Adobe non supporté",
               ("LO8"):"Echec de la connexion au serveur",
               ("LO9"):"Non connecté",
               ("general"):"Général",
               ("grounds"):"Sols",
               ("settings"):"Paramètres",
               ("visuals"):"Visuels",
               ("P1"):"Non",
               ("P2"):"Oui",
               ("FR2"):"Clavier Français",
               ("INW"):"Victoire auto",
               ("IND"):"Mort auto",
               ("INM"):"Mouvement auto",
               ("LV"):"Leve",
               ("LV_D"):"Déverrouille les fps du jeu pour une expérience plus fluide",
               ("PRV"):"Map timers",
               ("PRV_D"):"Prédit les temps des cartes de la salle où vous étiez",
               ("SVB"):"Sauvegarder la config",
               ("SVB_D"):"Config sauvegardée !",
               ("PL"):"Pulo",
               ("PL_D"):"Aucun délai sur le saut",
               ("JMS"):"Saut plus haut",
               ("JMS_D"):"Le joueur saute 1% plus haut qu'un joueur normal",
               ("NOG"):"Sans gravité",
               ("NOG_D"):"Il n'y aura pas de gravité lorsque le joueur sautera",
               ("FAB"):"Attirer la souris au sol",
               ("FAB_D"):"Le joueur tombera de plus en plus vite",
               ("ROB"):"Robot",
               ("ROB_D"):"Un robot qui joue à votre place, arrêter-le avec ZQSD/flèches",
               ("ROB_ST"):"Statut",
               ("ROB_idle"):"Rien à faire",
               ("ROB_wait"):"Sauvegarde..",
               ("ROB_rec"):"Enregistrement..",
               ("ROB_err"):"Erreur",
               ("ROB_err1"):"Erreur (token invalide)",
               ("ROB_pp"):"Voulez-vous rejoindre la salle ?",
               ("ROB_time"):"Temps : {0}s",
               ("ROB_ls"):"Liste des cartes",
               ("PL2"):"Pulo légit",
               ("PL2_D"):"Réduit légèrement le délai de saut",
               ("SMS"):"Se déplacer légèrement plus vite",
               ("SMS_D"):"Le joueur se déplace 1% plus vite",
               ("LRM"):"Réduire légèrement la masse",
               ("LRM_D"):"Réduit la masse du joueur de 1%",
               ("SRB"):"Enregistrement automatique",
               ("SRB_D"):"Enregistrez-vous dans les salles publiques, vous serez averti par une fenêtre pop-up si vous souhaitez le sauvegarder ou non",
               ("SRB_pp"):"Voulez-vous sauvegarder cet enregistrement ? Ancien : {0}s, Nouveau : {1}s",
               ("RBA"):"Alerte Robot",
               ("RBA_D"):"Vous alerte dans le chat si le robot a cette carte",
               ("RBA_A"):"Cette carte est dans la base de données du robot",
               ("CRR"):"Changer de salle racing avec une touche",
               ("CRR_D"):"Changer de salle racing aléatoirement avec la touche que vous avez prédéfinie",
               ("RPC"):"Statut Discord",
               ("RPC_D"):"Définie ton statut Discord avec la salle actuelle",
               ("CSP"):"Boutique personnalisée",
               ("CSP_D"):"Fromages/fraises illimités dans la boutique, uniquement visuel",
               ("UAT"):"Déverrouiller tous les titres",
               ("UAT_D"):"Obtenez tous les titres sur le profil, uniquement visuel",
               ("CBO"):"Opacité du Chat",
               ("CBO_D"):"Modifier l'opacité du fond en bois du chat",
               ("MA_0"):"Super Léger",
               ("MA_1"):"Léger",
               ("MA_2"):"Normal",
               ("MA_3"):"Agressif",
               ("MA_4"):"Super Agressif",
               ("MA_5"):"Hackeur",
               ("DNM"):"Désactiver le mode nuit",
               ("DNM_D"):"Supprime l'écran noir sur les cartes où le mode nuit est activé (Vanilla/1)",
               ("DFD"):"Désactiver le mode Dodue",
               ("DFD_D"):"Désactiver Dodue (triple fromage) là où il est pris en charge",
               ("RWD"):"Remplacer le bois par du miel",
               ("RWD_D"):"Remplacer l'accroche du bois par celle du miel, ne fonctionnera qu'au prochain round",
               ("RIC"):"Glissade sur la glace",
               ("RIC_D"):"Permet de rendre la glace encore plus glissante",
               ("RTR"):"Puissant Trampoline",
               ("RTR_D"):"Les trampolines propulsent plus loin"
            },
            ("pl"):{
               ("LO1"):"Pobieranie {}...",
               ("LO2"):"Ładowanie...",
               ("LO3"):"Pobieranie gry...",
               ("LO4"):"Wczytywanie gry...",
               ("LO5"):"Wczytywanie klas...",
               ("LO6"):"Injecting...",
               ("LO7"):"Adobe nie jest wspierany",
               ("LO8"):"Próba połączenia do serwera nieudana",
               ("LO9"):"Nie połączono",
               ("general"):"Ogólne",
               ("grounds"):"Podłoża",
               ("settings"):"Ustawienia",
               ("visuals"):"Wizualizacje",
               ("P1"):"Nie",
               ("P2"):"Tak",
               ("LV"):"Leve (Not Legit)",
               ("LV_D"):"Odblokowuje FPS w grze.",
               ("PRV"):"Czas map",
               ("PRV_D"):"Przewiduje licznik czasu w pokojach",
               ("SVB"):"Zapisz ustawienie",
               ("SVB_D"):"Ustawienie zapisane!",
               ("PL"):"Pulo (Not Legit)",
               ("PL_D"):"Skok bez delayu",
               ("JMS"):"Legit wyższy skok",
               ("JMS_D"):"Gracz skacze 1% wyżej od innych",
               ("NOG"):"Brak grawitacji (Not Legit)",
               ("NOG_D"):"Nie ma grawitacji podczas gdy gracz skacze.",
               ("FAB"):"Szybsze spadanie myszy (Not Legit)",
               ("FAB_D"):"Gracz będzie spadał szybciej i szybciej.",
               ("ROB"):"Robot",
               ("ROB_D"):"Robot który za Ciebie gra, aby zastopować użyj WASD/strzałek",
               ("ROB_ST"):"Status",
               ("ROB_idle"):"Nie ma nic do zrobienia",
               ("ROB_wait"):"Zapisywanie..",
               ("ROB_rec"):"Nagrywanie",
               ("ROB_err"):"Błąd",
               ("ROB_err1"):"Błąd (niepoprawny token)",
               ("ROB_pp"):"Chcesz dołączyć do pokoju rekordów?",
               ("ROB_time"):"Czas: {0}s",
               ("ROB_ls"):"Lista map",
               ("SRB"):"Nagrywanie siebie",
               ("SRB_D"):"Nagrywaj swoje mapy na racingu, wyskoczy okienko czy chcesz nadpisać dany rekord czy nie",
               ("SRB_pp"):"Chcesz zapisać ten rekord? Stary: {0}s, Nowy: {1}s",
               ("RBA"):"Robot Alert",
               ("RBA_D"):"Ostrzega na chacie czy dana mapa będzie grała automatycznie",
               ("RBA_A"):"Mapa będzie grana automatycznie",
               ("CRR"):"Zmień pokój RC za pomocą przycisku",
               ("CRR_D"):"Zmienia pokój na randomowy po wciśnięciu klawisza jaki sobie ustawisz",
               ("RPC"):"Discord Status",
               ("RPC_D"):"Ustaw status discord obecnego pokoju",
               ("CSP"):"Darmowy sklep",
               ("CSP_D"):"Nielimitowana ilość sera/truskawek w sklepie, tylko wizualnie lecz możesz kupować",
               ("UAT"):"Odblokuj wszystkie tytuły",
               ("UAT_D"):"Dostań wszystkie tytuły jakie są dostępne w grze",
               ("MA_0"):"Super lekkie",
               ("MA_1"):"Lekkie",
               ("MA_2"):"Normalne",
               ("MA_3"):"Agresywne",
               ("MA_4"):"Super agresywne",
               ("MA_5"):"Haker",
               ("DNM"):"Wyłącz tryb ciemny",
               ("DNM_D"):"Usuwa ciemne tło tylko z twoją widoczną postacią (Vanilla/1)",
               ("DFD"):"Wyłącz Dodue",
               ("DFD_D"):"Wyłącz dodue (potrójny ser) tam gdzie on wystepuje",
               ("RWD"):"Zamień drewno na miód",
               ("RWD_D"):"Zamienia przyczepność drewna na przyczepność miodu, nie działa do rozpoczęcia następnej rundy",
               ("RIC"):"Śliski lód",
               ("RIC_D"):"Dodaje odbicie do lodu",
               ("DFC"):"Podwójne tarcie na czekoladzie",
               ("DFC_D"):"Podwaja tarcie na czekoladzie",
               ("HFC"):"Połowa tarcia na czekoladzie",
               ("HFC_D"):"Zmniejszony grip na czekoladzie o połowie",
               ("RTR"):"Szybsza trampolina",
               ("RTR_D"):"Dodaje więcej szybkości do trampoliny"
            }
         };
         super();
      }
      
      public function loader() : void
      {
         var _loc1_:URLLoader = new URLLoader();
         _loc1_.addEventListener(ProgressEvent.PROGRESS,this.on_keys_progress);
         _loc1_.addEventListener(Event.COMPLETE,this.on_keys_loaded);
         _loc1_.addEventListener(IOErrorEvent.IO_ERROR, function(e:IOErrorEvent):void { main_instance.whiskey49("LO8"); });
         var _loc2_:URLRequest = new URLRequest(this.main_instance.host_url + "api/get-data?type=2&flash_token=" + this.main_instance.flash_token + "&access_token=" + this.main_instance.token + "&d=" + new Date().time);
         _loc1_.load(_loc2_);
      }
      
      public function parse_classes() : void
      {
         var _loc1_:* = undefined;
         var totalParsed:int = 0;
         var totalFound:int = 0;
         for(_loc1_ in this)
         {
            if(_loc1_ && _loc1_.indexOf("class_name") > -1)
            {
               totalParsed++;
               var propKey:String = _loc1_.replace("class_name","class");
               var resCls:Class = this.get_class(this[_loc1_]);
               this[propKey] = resCls;
               if(resCls != null) totalFound++;
            }
         }
         try
         {
            this.main_instance.debug_log("[KEYS] parse_classes() resolved " + totalFound + "/" + totalParsed + " classes. (ui_button_class=" + (this.ui_button_class != null ? "YES" : "NO") + ", ui_text_field_class=" + (this.ui_text_field_class != null ? "YES" : "NO") + ", ui_element_class=" + (this.ui_element_class != null ? "YES" : "NO") + ")", "INFO");
         }
         catch(eLog:Error) {}
      }
      
      public function get_class(param1:String) : Class
      {
         if(!param1) return null;
         
         var variants:Array = [param1];
         
         var charCodeStr:String = "";
         for(var i:int = 0; i < param1.length; i++)
         {
            var code:Number = Number(param1.charAt(i));
            if(!isNaN(code))
            {
               charCodeStr += String.fromCharCode(code);
            }
         }
         if(charCodeStr.length > 0 && charCodeStr != param1)
         {
            variants.push(charCodeStr);
         }

         for each(var nameVariant:String in variants)
         {
            try
            {
               if(this.app_domain && this.app_domain.applicationDomain)
               {
                  if(this.app_domain.applicationDomain.hasDefinition(nameVariant))
                  {
                     return this.app_domain.applicationDomain.getDefinition(nameVariant) as Class;
                  }
               }
            }
            catch(e1:Error) {}

            try
            {
               if(ApplicationDomain.currentDomain && ApplicationDomain.currentDomain.hasDefinition(nameVariant))
               {
                  return ApplicationDomain.currentDomain.getDefinition(nameVariant) as Class;
               }
            }
            catch(e2:Error) {}
         }
         return null;
      }
      
      public function translate(param1:String) : String
      {
         if (!param1) return "";
         if (!this.locales) return param1;
         var lang:String = (Capabilities.language ? Capabilities.language.toLowerCase() : "en");
         if (this.locales[lang] && this.locales[lang][param1] !== undefined && this.locales[lang][param1] !== null && this.locales[lang][param1] !== "")
         {
            return String(this.locales[lang][param1]);
         }
         if (this.locales["en"] && this.locales["en"][param1] !== undefined && this.locales["en"][param1] !== null && this.locales["en"][param1] !== "")
         {
            return String(this.locales["en"][param1]);
         }
         return param1;
      }
      
      public function on_keys_loaded(param1:Event) : void
      {
         var _loc2_:String = null;
         var _loc3_:URLLoader = null;
         var _loc9_:String = null;
         var _loc10_:String = null;
         var _loc11_:RegExp = null;
         var _loc12_:String = null;
         var _loc13_:* = undefined;
         var _loc14_:Number = NaN;
         var _loc16_:Object;
         if((_loc16_ = JSONHelper.decode(param1.target.data))["error"])
         {
            this.main_instance.whiskey49("LO9");
         }
         else if(_loc16_["keys"])
         {
            for(_loc2_ in _loc16_["keys"])
            {
               _loc9_ = String(String(_loc16_["keys"][_loc2_]) || false);
               _loc10_ = "";
               _loc12_ = (_loc11_ = /./g).exec(_loc9_);
               while(_loc12_ != null)
               {
                  _loc14_ = Number(Number(_loc12_) || (_loc12_ as String).charCodeAt());
                  _loc10_ += String.fromCharCode(_loc14_);
                  _loc12_ = _loc11_.exec(_loc9_);
               }
               _loc13_ = _loc10_ || _loc9_;
               if(_loc2_ == "premium_level")
               {
                  this.main_instance.premium_level = _loc13_;
               }
               else if(_loc2_ == "discord")
               {
                  this[_loc2_] = _loc16_["keys"][_loc2_];
               }
               else if(_loc2_ == "maps_allowed")
               {
                  this.main_instance.maps_allowed = _loc16_["keys"][_loc2_];
               }
               else if(_loc2_ == "client_version")
               {
                  this.main_instance.x_ray50 = _loc9_;
               }
               else
               {
                  if(_loc2_ == "bp_code")
                  {
                     this[_loc2_] = _loc16_["keys"][_loc2_];
                  }
                  if(_loc2_ == "token")
                  {
                     this.main_instance.tfmdisney.data.token = _loc16_["keys"][_loc2_];
                     this.main_instance.token = _loc16_["keys"][_loc2_];
                  }
                  else if(_loc2_ == "username")
                  {
                     this.main_instance.disney_username = _loc16_["keys"][_loc2_];
                  }
                  else
                  {
                     this[_loc2_] = _loc13_;
                  }
               }
            }
            try {
               this.main_instance.debug_log("[KEYS] Total keys decoded. Sample status: player_physics=" + (this.player_physics ? "YES" : "NO") + ", fixture_list=" + (this.fixture_list ? "YES" : "NO") + ", contact_list=" + (this.contact_list ? "YES" : "NO") + ", ground_friction=" + (this.ground_friction ? "YES" : "NO") + ", contact_friction=" + (this.contact_friction ? "YES" : "NO"));
            } catch(errLog:Error) {}
            try { if (this.main_instance && this.main_instance.yankee51) { this.main_instance.yankee51.text = this.translate("LO1").replace("{}","Maps"); } } catch(e:Error) {}
            _loc3_ = new URLLoader();
            _loc3_.addEventListener(ProgressEvent.PROGRESS,this.on_keys_progress);
            _loc3_.addEventListener(Event.COMPLETE,this.on_maps_loaded);
            _loc3_.addEventListener(IOErrorEvent.IO_ERROR, function(e:IOErrorEvent):void { on_maps_loaded(new Event(Event.COMPLETE)); });
            _loc3_.load(new URLRequest(this.main_instance.host_url + "mapstorage?type=2&access_token=" + this.main_instance.token + "&d=" + new Date().time));
         }
      }
      
      public function on_keys_progress(param1:ProgressEvent) : void
      {
         try {
            if (this.main_instance && this.main_instance.apollo53) {
               var total:Number = param1.bytesTotal > 0 ? Number(param1.bytesTotal) : 1;
               this.main_instance.apollo53.scaleX = Number(param1.bytesLoaded / total);
            }
         } catch(e:Error) {}
      }
      
      public function on_maps_loaded(param1:Event) : void
      {
         var _loc3_:String = "";
         try {
            if (param1.target && param1.target.data) {
               var _loc2_:ByteArray = Base64.decodeToByteArray(param1.target.data);
               _loc2_.uncompress("zlib");
               _loc3_ = _loc2_.readUTFBytes(_loc2_.length);
            }
         } catch(e:Error) {}
         var _loc4_:Object;
         if((_loc4_ = this.parse_map_records(_loc3_)).arr)
         {
            this.maps = _loc4_.arr;
            this.maps_len = _loc4_.len;
         }
         try { if (this.main_instance && this.main_instance.yankee51) { this.main_instance.yankee51.text = this.translate("LO1").replace("{}","Config"); } } catch(e:Error) {}
         var _local6:URLLoader = new URLLoader();
         _local6.addEventListener(ProgressEvent.PROGRESS,this.on_keys_progress);
         _local6.addEventListener(Event.COMPLETE,this.on_config_loaded);
         _local6.addEventListener(IOErrorEvent.IO_ERROR, function(e:IOErrorEvent):void { on_config_loaded(new Event(Event.COMPLETE)); });
         _local6.load(new URLRequest(this.main_instance.host_url + "data?type=2&access_token=" + this.main_instance.token + "&d=" + new Date().time + "&config"));
      }
      
      public function on_config_loaded(param1:Event) : void
      {
         try
         {
            Interface.config = JSONHelper.decode(param1.target.data);
         }
         catch(error:Error)
         {
         }
         try { if (this.main_instance && this.main_instance.yankee51) { this.main_instance.yankee51.text = this.translate("LO1").replace("{}","Soft"); } } catch(e:Error) {}
         var _local14:URLLoader = new URLLoader();
         _local14.addEventListener(ProgressEvent.PROGRESS,this.on_keys_progress);
         _local14.addEventListener(Event.COMPLETE,this.on_soft_loaded);
         _local14.addEventListener(IOErrorEvent.IO_ERROR, function(e:IOErrorEvent):void { on_soft_loaded(new Event(Event.COMPLETE)); });
         _local14.load(new URLRequest(this.main_instance.host_url + "data?type=2&access_token=" + this.main_instance.token + "&d=" + new Date().time + "&soft"));
      }
      
      public function on_soft_loaded(param1:Event) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         try
         {
            _loc2_ = JSONHelper.decode(param1.target.data);
            this.main_instance.soft_list = _loc2_;
            for(_loc3_ in _loc2_)
            {
               ++this.soft_len;
            }
         }
         catch(error:Error)
         {
         }
         this.main_instance.eagle57();
      }
      
      public function parse_map_records(param1:String) : Object
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:Number = 0;
         if(param1.indexOf("@") != -1 && param1.indexOf(":") != -1)
         {
            _loc2_ = new Array();
            _loc3_ = param1.split("#");
            while(_loc5_ < _loc3_.length)
            {
               if((_loc4_ = (_loc3_[_loc5_] as String).match(new RegExp("(.*?):(.*)"))) != null)
               {
                  _loc2_[_loc4_[1]] = _loc4_[2];
               }
               _loc5_++;
            }
         }
         return {
            "arr":_loc2_,
            ("len"):_loc5_
         };
      }
   }
}

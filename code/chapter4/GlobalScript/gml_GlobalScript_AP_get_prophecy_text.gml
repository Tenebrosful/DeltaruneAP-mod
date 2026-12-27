/// IMPORT
function AP_get_prophecy_text()
{
  if (array_length(global.AP_other_games) == 0)
    return ""
  
  var diceroll_game = irandom(array_length(global.AP_other_games) - 1)
  var game_name = global.AP_other_games[diceroll_game];
  var text;

  switch(game_name)
  {
    case "Adventure":
      prophecies = [
        "THE DOT BECKONS#A MAN BEHIND THE WALL", // Allison Fleischer
      ]
      break;
    case "A Hat in Time":
      prophecies = [
        "VAULT OF HOURGLASSES SCATTERED,#THE KID OF HATS WILL GO GATHER.", // LadyRalsei
        "THE KID WILL MISPLACE#ALL OF HER PIECES", // its_r0sie
      ]
      break;
    case "A Link Between Worlds":
      prophecies = [
        "WHEN 3000 GEMS SPLASH, #A GIFT AWAITS", // TokenOrGaslighteracle
      ]
      break;
    case "Autopelago":
      prophecies = [
        "THE MICE SHALL, WITH NO INTERACTION#BRING ITEMS TO THOSE OF ALL FACTIONS", // TokenOracle
      ]
      break;
    case "Axiom Verge":
      prophecies = [
        "LOOK AT THE TOP, WHERE ATHETOS LIES#HE GAZES BACK WITH SIMILAR EYES", // Axiom Verge
      ]
      break;
    case "Animal Well":
      prophecies = [
        "THE MANTICORE SHALL ESCAPE#THE BOUNDS OF ITS WORLD", // Brynatron
      ]
      break;
    case "Balatro":
      prophecies = [
        "THE BUFFOON PACK#CONTAINS A CREDIT CARD.", // green.guy
        "THE CARD ON THE LEFT#BECOMES THE CARD ON THE RIGHT", // TokenOracle
        "THE HANGING CHAD WILL SAY#\"AGAIN\", THEN \"AGAIN\".", // moonbeam914
        "THE WHEEL OF FORTUNE#WILL SAY \"NOPE!\"", // moonbeam914
      ]
      break;
    case "Battle for Bikini Bottom":
      prophecies = [
        "TO STOP THE ROBOTIC RAGE,#THREE SEA CREATURES ENGAGE", // LadyRalsei
      ]
      break;
    case "Bloons TD6":
      prophecies = [
        "THE MONKEYS SHALL FIGHT BACK#THE ETERNAL BLOON ATTACK.", // Bloons TD6
      ]
      break;
    case "Blue Prince":
      prophecies = [
        "THE FORTY-SIXTH ROOM#SHALL BE UNLOCKED", // Brynatron
        "BLUE PROPHECIES#SHALL ALWAYS BE TRUE", // Brynatron
        "THE NEPHEW WILL#FIND HIS INHERITANCE.", // moonbeam914
      ]
      break;
    case "Call of Duty: Black Ops 3":
      prophecies = [
        "WHEN TWO WILL FALL, SAVE ONLY THE RAY GUN", // laceygamez
      ]
      break;
    case "Cassette Beast":
      prophecies = [
        "THROUGH NEW WIRRAL'S GESTALT#THE ARCHANGEL MEETS HIS END" // coreplay
      ]
      break;
    case "Castlevania: Portrait of Ruin":
      prophecies = [
        "THE ENTRUSTED DUO WILL SAY#\"CHARLOTTE,\" AND THEN \"JONATHAN.\"", // KatieMya
      ]
      break;
    case "Celeste":
      prophecies = [
        "THE BEARDED ONE WILL SAY#\"YO\" THEN \"LO\"", // TokenOracle
        "THE GIRL AND A PART OF HER#SHALL BECOME ONE", // TokenOracle
        "THE LORD OF ROOMS, LONG DECEASED,#SHALL JOIN A STRAWBERRY FEAST", // TokenOracle
      ]
      break;
    case "Celeste 64":
      prophecies = [
        "A NOSTALGIC VISIT TO A FAMILIAR MOUNTAIN",
      ]
      break;
    case "Choo Choo Charles":
      prophecies = [
        "THE CHARIOT CAN ONLY BE STOPPED#BY GETTING IN SOME HEADSHOTS", // TokenOracle
      ]
      break;
    case "Clique":
      prophecies = [
        "THE BUTTON WILL BE ACTIVATED", // Brynatron
      ]
      break;
    case "Cuphead":
      prophecies = [
        "TWO CUP TWINS, BOUND BY DEBT,#A DEVIL'S DEAL THEY SHALL REGRET", // Kyarah
      ]
      break;
    case "Dark Souls Remastered":
      prophecies = [
        "THE LORD OF CINDER,#HOLLOWED AWAY IN A KILN SET AFLAME.", // Loof
      ]
      break;
    case "Dark Souls II":
      prophecies = [
        "THE HOLLOW SHALL SEEK LIGHT, DARK#AND WHAT LIES BEYOND.", // Loof
      ]
      break;
    case "Dark Souls III":
      prophecies = [
        "TO SAVE A DYING FLAME#LORDS OF CINDER RISE FROM THE GRAVE.", // Loof
      ]
      break;
    case "Deep Rock Galactic":
      prophecies = [
        "THE DWARF WILL BE WARNED#\"SWARM,\" THEN AGAIN \"SWARM!\"", // reijing
        "THE PROSPECTORS WILL SAY #\"ROCK\" AND THEN \"STONE\"", // Fewffwa
      ]
      break;
    case "Devil May Cry 3":
      prophecies = [
        "SOMETIMES,#EVEN A DEVIL MAY CRY.", // jade_m_c_0
      ]
      break;
    case "Earthbound":
      prophecies = [
        "WHEN METEOR DESCENDED UNTO LAND,#A MESSAGE BROUGHT FROM A RUINED TOMORROW", // GamerGuyKat
      ]
      break;
    case "Elden Ring":
      prophecies = [
        "A SIN IT MAY BE,#BUT THE ERDTREE SHALL BURN.", // Allison Fleischer
        "THE CALL OF LONG-LOST GRACE#SPEAKS TO THE LOATHSOME DUNG EATER", // Allison Fleischer
      ]
      break;
    case "Elden Ring Nightreign":
      prophecies = [
        "THE BELL BEARING HUNTER#OFFERS NO QUARTER.", // Allison Fleischer
      ]
      break;
    case "Fez":
      prophecies = [
        "TO STOP THE WORLD'S COLLAPSE,#THE CUBES WILL FILL THE GAPS", // LadyRalsei
      ]
      break;
    case "Five Nights at Freddy's Pentalogy":
      prophecies = [
        "THE URSINE WILL SAY \"HOR\"#FIVE TIMES, THEN MORE", // aNyoomie
        "THE YELLOW BEAR WILL ATTACK #WHEN HIS VISAGE IS SEEN", // Fewffwa
      ]
      break;
    case "GLYPHS":
      prophecies = [
        "THE FALLEN TYRANT FIGHTS FOR REDEMPTION#THE PATH AWAITS THEM YET", // BuffYoda21
        "THE GLYPHS TELL THE STORY#OF THE SOUL WHO FOUND THE TRUTH", // BuffYoda21
      ]
      break;
    case "Hades":
      prophecies = [
        "THE ONE BORN IN FLAME#WILL DIE IN SNOW.", // moonbeam914
        "THE SON, FIGHTING WITH HELL-BOUND LIFE#REACHES HIS MOTHER, STRIFE BY STRIFE", // TokenOracle
      ]
      break;
    case "Haste: Broken Worlds":
      prophecies = [
        "THE BROKEN WORLDS#THROUGH HASTE WILL BE REBORN", // Ropuce
      ]
      break;
    case "Hello Kitty: Roller Rescue":
      prophecies = [
        "AT RELIANCE'S END,#THE CAT SHALL LEAVE NO SURVIVORS",
        "THE KITTY SHALL KNOW WAR.#SLAUGHTER AND SETTLE THE SCORE.", // SeesawEffect
        "THE KITTY'S CHARIOT CANNOT BE STOPPED",
      ]
      break;
    case "Here Comes Niko!":
      prophecies = [
        "PROFESSIONAL FRIENDS ARE SO FEW#THEY WILL ACE THE INTERVIEW", // LadyRalsei
      ]
      break;
    case "Hi-Fi RUSH":
      prophecies = [
        "THE DEFECT, WITH ARM FOR TRASH#SHALL BEAT THE NEW CHIEF TO ASH", // coreplay
      ]
      break;
    case "Hollow Knight":
      prophecies = [
        "THE KNIGHT,#CREATED TO TAKE ITS SIBLING'S PLACE.", // green.guy
      ]
      break;
    case "Hungry Pumkin":
      prophecies = [
        "THE MAN OF PUMKINS#CRAVES THE BUTTER", // LadyRalsei
        "THE GOURD WILL#ANNOUNCE ITS VORACITY.", // reijing
      ]
      break;
    case "Hylics 2":
      prophecies = [
        "THE LORD, RETURNING,#ERECTS THE HYLEMXYLEM.", // green.guy
      ]
      break;
    case "Inscryption":
      prophecies = [
        "THE ENDLESS BATTLE FOR CONTROL,#THE SCRYBES SEARCHING FOR THEIR GOAL.", // green.guy
        "THE CHALLENGER LOSES THEIR EYE #TO SEE THEIR GUIDE.", // Gaslighter
        "THE LORD OF THE SCREENS #SHALL BREAK FREE.", // Gaslighter
        "WHEN THE FOOL THINKS THEY'VE WON, #ALL WILL BE UNDONE.", // Gaslighter
        "THE SCRYBE OF THE WILD#CAPTURES THE MOON.", // Camera-Is-Me
        "THE SCRYBE OF BEASTS#SHALL DEFEAT THE MACHINE.", // moonbeam914
      ]
      break;
    case "Kirby 64 - The Crystal Shards":
      prophecies = [
        "TO DARK STAR, ON WARP STAR THEY SEND#A PUFF BALL, TO FIGHT ALL WORLDS' END",
      ]
      break;
    case "Kirby Nightmare in Dream Land":
      prophecies = [
        "THE LORD OF NIGHTMARES#BY THE PINK TERROR SHALL BE DEFEATED",
      ]
      break;
    case "League of Legends":
      prophecies = [
        "A RIFT OPENS, A TOWER IS BORN#THE CHAMPION TAKES FLIGHT",
      ]
      break;
    case "Library of Ruina":
      prophecies = [
        "THE AMATEUR PSYCHIC#SHALL OVERCOME HIS TEACHER.", // mystifooo
      ]
      break;
    case "Lingo":
      prophecies = [
        "THE WORDSMITH WILL#ASCEND THE ORANGE TOWER.", // moonbeam914
      ]
      break;
    case "Luigi's Mansion":
      prophecies = [
        "A HERO, CLAD IN GREEN,#WARILY SUCKS THE MANSION CLEAN.", // KatieMya
      ]
      break;
    case "Majora's Mask Recompiled":
      prophecies = [
        "THE HERO OF COURAGE ROAMS THE STREETS#THE SAME THREE DAYS HE REPEATS", // green.guy
        "THE MASKED ONE,#A TERRIBLE FATE", // Gaslighter
      ]
      break;
    case "Mario and Luigi Dream Team":
      prophecies = [
        "WHEN THE TYRANT ROARS, #THE GREEN HERO RISES", // Gaslighter
        "THE BEAST BETRAYS THE VAMPIRE", // Gaslighter
        "THE BROTHERS WHO TRAVEL DREAMS#SHALL BANISH THE NIGHTMARE'S HEAVEN" // coreplay
      ]
      break;
    case "Mario Kart Double Dash":
      prophecies = [
        "TWO DRIVERS MUST GO FASTER#ALL CUPS SHALL BE MASTERED", // LadyRalsei
      ]
      break;
    case "Mega Man Zero 3":
      prophecies = [
        "THE FRAUDULENT REPLOID,#THE LEGENDARY REPLOID.", // KatieMya
      ]
      break;
    case "Metroid Fusion":
      prophecies = [
        "THE AVIANS' DAUGHTER,#SET TO PURGE THE POISON.", // Allison Fleischer
        "THE PIRATES' MORPH BALL#RENDS BROKEN AND TWISTED.", // Allison Fleischer
      ]
      break;
    case "Metroid Prime":
      prophecies = [
        "THE AVIANS' DAUGHTER,#SET TO PURGE THE POISON.", // Allison Fleischer
        "THE PIRATES' MORPH BALL#RENDS BROKEN AND TWISTED.", // Allison Fleischer
      ]
      break;
    case "Metroid: Zero Mission":
      prophecies = [
        "THE LONE BOUNTY HUNTER,#SENT AS A LAST RESORT.", // green.guy
      ]
      break;
    case "Minecraft":
    case "Minecraft Fabric":
      prophecies = [
        "THE SOULS OF THE DAMNED#COMBINED WITH BLACK SKULLS", // Gaslighter
        "FIRST THEY WILL MINE,#THEN THEY WILL CRAFT.", // theemeraldsword85
      ]
      break;
    case "Monomoon":
      prophecies = [
        "THE WYRM SHALL BE BIRTHED#UNTO THE DARKNESS", // Brynatron
      ]
      break;
    case "Nine Sols":
      prophecies = [
        "THE IMMORTAL WILL PERFORM#\"SICKNASTY SCHMOVEMENT\"",
      ]
      break;
    case "Noita":
    case "Noita-Killsanity":
      prophecies = [
        "SACRIFICE IN THE PURSUIT OF KNOWLEDGE#IS THE HIGHEST TRIBUTE TO THE GODS", // BuffYoda21
      ]
      break;
    case "Old School Runescape":
      prophecies = [
        "32 QUEST POINTS IN ALL.#SEEK THE DRAGON'S FALL.", // SeesawEffect
      ]
      break;
    case "Ori and the Blind Forest":
      prophecies = [
        "THE FLAMES OF THE MOUNTAIN PYRE,#OWL AND SPIRIT FIGHT FOR DESIRES", // LadyRalsei
      ]
      break;
    case "Ori and the Will of the Wisps":
      prophecies = [
        "TO STOP THE SPIRIT WILLOW'S DECAY,#A YOUNG SPIRIT FINDS THEIR WAY", // LadyRalsei
      ]
      break;
    case "Outer Wilds":
      prophecies = [
        "THE FOUR-EYED WILL WITNESS#THE END… AGAIN.", // Camera-Is-Me
        "THE HATCHLING SHALL ROAM THE PLANETS#IN THEIR PURSUIT OF KNOWLEDGE.", // Outer Wilds
      ]
      break;
    case "Paper Mario":
      prophecies = [
        "WISHES DENIED, STAR ROD STOLEN#HERO'S RESOLVE REMAINS UNBROKEN", // LadyRalsei
      ]
      break;
    case "Paper Mario: The Thousand-Year Door":
      prophecies = [
        "THE CRYSTAL STARS, GATHERED,#OPEN THE PALACE OF SHADOW.", // green.guy
      ]
      break;
    case "Placid Plastic Duck Simulator":
      prophecies = [
        "BEWARE!#THE DUCKS CANNOT BE CONTAINED.", // Loof
      ]
      break;
    case "Plants vs. Zombies":
      prophecies = [
        "THE UNDEAD DOCTOR INVADES,#THE FLORA FIGHTS BACK.", // LadyRalsei
        "THE ZOMBIES SHALL LAUNCH#AN ALL OUT ATTACK ON YOUR HOUSE" // green.guy (i did make "houze" spelled correctly tho.. sry)
      ]
      break;
    case "Pokemon Crystal":
    case "Pokemon HeartGold and SoulSilver":
      prophecies = [
        "THE MEDICINE WILL RESTORE#THE HOUSE OF LIGHT", // TokenOracle
      ]
      break;
    case "Pokemon Black and White":
      prophecies = [
        "TRUTH AND IDEALS#TWO TRAINERS WIELD", // LadyRalsei
        "THE CHILD WILL BEST THE CHAMPION#TO PROVE THEIR IDEALS AS TRUTH",
      ]
      break;
    case "Pokemon Emerald":
      prophecies = [
        "TEAMS BATTLE FOR BOTH LAND & SEA#THE DRAGON OF SKY STOPS THE SPREE", // LadyRalsei
        "THE ARBITER OF LAND AND SEA,#COILED WITHIN THE FIRMAMENT.", // mothbeanie
      ]
      break;
    case "Pokemon Platinum":
      prophecies = [
        "THE RULER OF DISTORTION#SHALL RETURN TO THE MOUNTAIN.", // Seafo
      ]
      break;
    case "Pokemon Red and Blue":
    case "Pokemon FireRed and LeafGreen":
      prophecies = [
        "NO! THE CATERPIE#CANNOT HACK IT!", // Rey
      ]
      break;
    case "Portal 2":
      prophecies = [
        "TO ESCAPE HER CERTAIN DOOM,#THE TEST SUBJECT SHOOTS THE MOON", // LadyRalsei
        "THE COMPUTER BECOMES A POTATO.",
      ]
      break;
    case "Pseudoregalia":
      prophecies = [
        "PRINCESS LOST IN DREAMS DISTORTED#BREAKER OF DREAMS ISN'T THWARTED", // LadyRalsei
        "THEY TOOK AWAY#ALL HIS FURNITURE.", // Pseudoregalia
      ]
      break;
    case "Psychonauts":
      prophecies = [
        "THE AMATEUR PSYCHIC#SHALL OVERCOME HIS TEACHER.", // green.guy
      ]
      break;
    case "Rabbit and Steel":
      prophecies = [
        "A NAMELESS RABBIT IN A DIVIDED WORLD",
      ]
      break;
    case "Refunct":
      prophecies = [
        "WITH THE GRASS GATHERED#THEY WILL ASCEND TO [HEAVEN]", // Speak22
      ]
      break;
    case "R.E.P.O":
      prophecies = [
        "SEMIBOTS SENT TO GATHER WEALTH,#HAUNTED DEPTHS, THEY RISK THEIR HEALTH", // Kyarah
      ]
      break;
    case "Rhythm Doctor":
      prophecies = [
        "EVERYONE'S RHYTHM#CARESSED BY AN EMPLOYEE'S BUTTON", // coreplay
      ]
      break;
    case "Rabbit and Steel":
      prophecies = [
        "A NAMELESS RABBIT IN A DIVIDED WORLD",
      ]
      break;
    case "Ratchet & Clank 2 - Going Commando":
      prophecies = [
        "THE LOMBAX KNOWS:#\"THIS GALAXY BLOWS!\"", // Allison Fleischer
      ]
      break;
    case "Risk of Rain":
      prophecies = [
        "AND HIS MUSIC WAS ELECTRIC", // LVcoloredmagic
      ]
      break;
    case "Risk of Rain 2":
      prophecies = [
        "AND HIS MUSIC WAS ELECTRIC", // LVcoloredmagic
        "TWO BROTHERS, UNRECONCILED.#THE KING OF NOTHING WAS EXILED.", // LVcoloredmagic
      ]
      break;
    case "Scooby Doo: Night of 100 Frights":
      prophecies = [
        "THE DOG'S MYSTERY TASK,#MONSTERS MUST BE UNMASKED", // LadyRalsei
      ]
      break;
    case "Sekiro: Shadows Die Twice":
      prophecies = [
        "A WOLF, BOUND BY AN IRON CODE.", // Allison Fleischer
        "THE WARRIOR PUSHED BY SEKIRO#SCREAMS HIS LAST: \"ROBERTO!\"" // Allison Fleischer
      ]
      break;
    case "Ship of Harkinian":
      prophecies = [
        "THE SACRED REALM SHALL BE BREACHED#AND THE KINGDOM SHALL FALL BY HIS HAND", // BuffYoda21
      ]
      break;
    case "Simon Tatham's Portable Puzzle Collection":
      prophecies = [
        "THEY WILL MINE#THEN THEY WILL SWEEPER", // speak22
      ]
      break;
    case "Skyward Sword":
      prophecies = [
        "THE HERO OF THE SKY#WHO FORGED THE ULTIMATE BLADE.", // Yoshi128986
      ]
      break;
    case "Slay The Spire":
      prophecies = [
        "THE WINGED ONE WILL.SAY#\"CAW\" AND THEN \"CAW\"", // TokenOracle
      ]
      break;
    case "Slay the Spire II":
      prophecies = [
        "THE FOOL CRIES WITH GLEE#\"WAH\", \"CHO\", AND \"KI\".", // LVcoloredmagic
      ]
      break;
    case "Slime Rancher":
      prophecies = [
        "1,000 LIGHT YEARS AWAY#A GIRL KEEPS SLIMES AT BAY", // LadyRalsei
        "A DESERT CAST#WITH PILLARS OF GLASS.", // Skwogen
        "THE TREES TOWER OVER#AND MOSS BLANKETS THE EARTH", // Skwogen
        "A QUARRY OF STONE IMBUED#ALL WITH INDIGO HUES", // Skwogen
      ]
      break;
    case "SlotLock":
      prophecies = [
        "CAGED AND HELD STILL#THE ISLANDS THEMSELVES", // Skwogen
      ]
      break;
    case "Sonic Adventure 2: Battle":
      prophecies = [
        "THE BLUE-SPIKED WILL SAY#\"I FOUND YOU,\" AND THEN \"FAKER!\"", // Ropuce
      ]
      break;
    case "Sonic Frontiers":
      prophecies = [
        "WHERE STARFALL MEETS THE ANCIENT SEA,#A BLUE BLUR RUNS TO SET THEM FREE", // Kyarah
      ]
      break;
    case "Spirit Tracks":
      prophecies = [
        "THE HERO OF TRAINS#SHALL RESTORE THE TRACKS", // ArcherestArcher
      ]
      break;
    case "Spyro The Dragon":
      prophecies = [
        "THE DRAGON SHALL BE THANKED#FOR FREEING THEIR KIND.", // Loof
      ]
      break;
    case "Spyro 2":
      prophecies = [
        "THE DRAGON WILL FINALLY#GET THEIR VACATION.", // Loof
      ]
      break;
    case "Starcraft 2":
      prophecies = [
        "THE HERO MUST CONSTRUCT#ADDITIONAL PYLONS.", // laceygamez
      ]
      break;
    case "Subnautica":
      prophecies = [
        "STRANDED ON AN OCEAN CRATER,#TO FIND A CURE THEY MUST DIVE DEEPER.", // Loof
      ]
      break;
    case "Super Mario Sunshine":
      prophecies = [
        "THE ISLE OF DOLPHIN'S SHINE#TAINTED BY PAINT.", // Ropuce
      ]
      break;
    case "Super Metroid":
      prophecies = [
        "THE LAST METROID#WILL LEAVE CAPTIVITY.", // Allison Fleischer
      ]
      break;
    case "Super Smash Bros. Brawl - The Subspace Emissary":
      prophecies = [
        "THE HAND OF THE MASTER, #PUPPETED FROM BEYOND", // Gaslighter
      ]
      break;
    case "Symphony of the Night":
      prophecies = [
        "THE SON OF THE DARK LORD, #WILL CONQUER DEVIL, REVERSED.", // laceygamez
      ]
      break;
    case "System Shock 2":
      prophecies = [
        "THE INSECT WILL FIND#A HUSK LEFT BEHIND", // laceygamez
        "THE MANY AND THE MOTHER#WILL EACH BIRTH AN AGE", // laceygamez
      ]
      break;
    case "Team Fortress 2":
      prophecies = [
        "IN NUMBERS, HUNDREDS LONG,#BIG ROBOTS DELIVER A BOMB", // Fewffwa
        "THE INVISIBLE MAN,#RIGHT BEHIND MANN", //Gaslighter
      ]
      break;
    case "Terraria":
      prophecies = [
        "THE BEAST BEYOND THE MORTAL PLANE#STRIPPED OF ITS BONES, EYE, AND BRAIN.", // theemeraldsword85
        "THE NASCENT JUNGLE QUEEN:#VERY, VERY FRAGILE" // mothbeanie
      ]
      break;
    case "The Binding of Isaac Repentance":
      prophecies = [
        "THE CHILD WILL ESCAPE#INTO THE BASEMENT", // ivangusev123
      ]
      break;
    case "The Messenger":
      prophecies = [
        "THROUGH THE POWER OF MUSIC,#THE SCROLL SHALL MEET ITS MAKER",
        "THROUGH THE HEALING HAND OF NATURE,#A FALLEN MESSENGER SHALL BE REDEEMED",
        "AN OLD ENEMY HAS BEEN WAITING#TO HELP THE MESSENGER",
      ]
      break;
    case "The Wind Waker":
      prophecies = [
        "WINDS OF CHANGE#DROWN OLD HYRULE", // Allison Fleischer
      ]
      break;
    case "The Witness":
      prophecies = [
        "THE LASER LIGHT WILL REACH THE PEAK.", // Camera-Is-Me
        "LINES SHALL BE DRAWN,#STARTING FROM CIRCLES.",
      ]
      break;
    case "Touhou 18 ~ Unconnected Marketeers":
      prophecies = [
        "A TRANSACTION UNDER A LUNAR RAINBOW",
      ]
      break;
    case "Touhou Eiyashou ~ Imperishable Night":
      prophecies = [
        "THE POINTY-HATTED ONE WILL SAY#\"ALL OF IT IS ALICE'S FAULT\"",
        "THE FALSE MOON HUNG LONG IN THE SKY.", // LVcoloredmagic
        "FIVE IMPOSSIBILITIES,#FULFILLED BY \"PHANTASM\".", // LVcoloredmagic
      ]
      break;
    case "Touhou Fuujinroku ~ Mountain of Faith":
      prophecies = [
        "TWO GODS,#DWELLING ATOP THE PRIMORDIAL MOUNTAIN",
        "THE KAPPA'S OPTICAL CAMOUFLAGE#CAN BE STOPPED",
      ]
      break;
    case "Touhou Koumakyou ~ the Embodiment of Scarlet Devil":
      prophecies = [
        "THE NIGHT IS LONG,#AND THE MIST AS RED AS A GROUND CHERRY",
        "THE MAID WILL MAKE THE MIKO WASTE A BOMB#BEFORE THE MISTRESS GETS MAD AT HER",
      ]
      break;
    case "Touhou Youyoumu ~ Perfect Cherry Blossom":
      prophecies = [
        "A NETHERWORLD BASKED IN PUREST SPRING#BENEATH IT GREW ETERNAL WINTER",
        "A SWORD, THE THINGS IT CAN CUT#NEXT TO NONE",
        "THE SHIKIGAMI NEWLY RE-POSSESSED,#AND FEELING FRESHY-FRESH",
      ]
      break;
    case "TUNIC":
      prophecies = [
        "THE GOLDEN PATH#THE GREATEST SPELL", // Brynatron
        "AGAIN THE HEIRS BATTLE,#THE SAME FIGHT FOUGHT UNCOUNTABLE TIMES!", // Rey
        "THE RUIN SEEKER#SHARES THEIR WISDOM", // Rey
        "THE TINY FOX, WITH INNOCENT JOY#THINKS A KEY TO BE JUST A MERE TOY", // Rey
      ]
      break;
    case "Twilight Princess":
      prophecies = [
        "THE USURPER KING SHALL STAND HIS LAST#WITH MEMORIES OF BATTLES PAST", // RoobyRoo
      ]
      break;
    case "ULTRAKILL":
      prophecies = [
        "THE ARCHANGEL,#WRACKED WITH IMPERFECT HATRED.", // theemeraldsword85
      ]
      break;
    case "Undertale":
      prophecies = [
        "BY ANGEL'S RETURN,#THE UNDERGROUND SHALL BE EMPTIED.", // Yoshi128986
        "THE MACHINE WITH MONSTER SOUL#WILL SAY \"OH\" AND THEN \"YES\"", // TokenOracle
        "THE KING OF MONSTERS#WILL WATER THE PLANTS.", // TokenOracle
        "THEY WILL BE FILLED WITH#DETERMINATION.", // Speak22
      ]
      break;
    case "Undertale Yellow":
      prophecies = [
        "THE SIXTH SOUL#SHALL UPHOLD JUSTICE", // Yoshi128986
        "THE SEVENTH FALLEN,#WILL TRAVEL TO THE EAST." // green.guy
      ]
      break;
    case "Void Stranger":
      prophecies = [
        "THE ENVIOUS,#SHALL ATTAIN THE HEART OF \"DIS\"", // Brynatron
        "GRAY SHALL CHOOSE THE UNBORN CHILD#OVER HER OWN CHARGE", // RoobyRoo
      ]
      break;
    case "VVVVVV":
      prophecies = [
        "THE RED ONE WILL SAY#\"I'M\", AND THEN \"HELPING!\"", // Allison Fleischer
        "THE CAPTAIN'S ADVICE:#\"YOU SHOULD BE YOURSELF!\"", // mothbeanie
        "VENI VIDI VICI", // mothbeanie
        "TRY JIGGLING THE ANTENNA", // mothbeanie
      ]
      break;
    case "DELTARUNE": 
      prophecies = [
        "THE ANGEL,#FULFILLING THE PROPHECY OF DELTARUNE",
        "default", // if this is chosen, it'll display the prophecy normally there
        ]
      break;
    case "<archipelago>": 
      prophecies = [
        "THE ANGELS WILL SEND#ITEMS TO AND FRO", 
        "THE VISIT WITH THE BURGER MONARCH#REMAINS ETERNAL.",
        "A KEY TO PROGRESSION,#FORGOTTEN IN THE FIRST SPHERE",
        "SIX CIRCLES SHOWN IN GLASS#TOPPED BY EACH WORLD'S FORECAST", // LVcoloredmagic
        ]
      break;
    default:
      return AP_get_prophecy_text();
      break;
  }

  var subroll = irandom(array_length(prophecies) - 1)

  return prophecies[subroll];
}
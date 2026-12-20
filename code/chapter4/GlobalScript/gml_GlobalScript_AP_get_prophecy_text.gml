/// IMPORT
function AP_get_prophecy_text()
{
  if (array_length(global.AP_other_games) == 0)
    return ""
  
  var diceroll_game = irandom(0, array_length(global.AP_other_games) - 1)
  var game_name = global.AP_other_games[diceroll_game];
  var text;

  switch(game_name)
  {
    case "DELTARUNE":
      prophecies = ["THE ANGEL,#FULFILLING THE PROPHECY OF DELTARUNE"]
      break;
    default:
      prophecies = [
        "THE ANGELS WILL SEND#ITEMS TO AND FRO", 
        "THE VISIT WITH THE BURGER MONARCH#REMAINS ETERNAL."
        ]
      break;
  }

  var subroll = irandom(0, array_length(prophecies) - 1)

  return prophecies[subroll];
}
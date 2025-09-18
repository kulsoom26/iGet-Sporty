import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:image_picker/image_picker.dart';

class CricketPlayerModel {
  String playerName;
  String playerId;
  XFile? playerImage;
  String playerType;

  CricketPlayerModel({
    required this.playerName,
    required this.playerId,
    this.playerImage,
    required this.playerType,
  });
}

class BatterModel {
  String playerName;
  int runs;
  int ballsFaced;
  int fours;
  int sixes;
  double strikeRate;
  RxBool isOnStrike;
  RxBool isOut;

  BatterModel({
    required this.playerName,
    this.runs = 0,
    this.ballsFaced = 0,
    this.fours = 0,
    this.sixes = 0,
    this.strikeRate = 0.0,
    bool isOnStrike = false,
    bool isOut = false,
  })  : isOnStrike = RxBool(isOnStrike),
        isOut = RxBool(isOut);

  void calculateStrikeRate() {
    if (ballsFaced > 0) {
      strikeRate = (runs / ballsFaced) * 100;
    }
  }
}

class BowlerModel {
  String playerName;
  double overs;
  int maidens;
  int runsConceded;
  int wickets;
  double economy;

  BowlerModel({
    required this.playerName,
    this.overs = 0.0,
    this.maidens = 0,
    this.runsConceded = 0,
    this.wickets = 0,
    this.economy = 0.0,
  });

  void calculateEconomy() {
    if (overs > 0) {
      economy = runsConceded / overs;
    }
  }
}

class PartnershipModel {
  final String player1Name;
  final String player2Name;
  final int partnershipRuns;
  final int partnershipBalls;
  final int player1Runs;
  final int player1Balls;
  final int player2Runs;
  final int player2Balls;

  PartnershipModel({
    required this.player1Name,
    required this.player2Name,
    required this.partnershipRuns,
    required this.partnershipBalls,
    required this.player1Runs,
    required this.player1Balls,
    required this.player2Runs,
    required this.player2Balls,
  });
}

class OutModel {
  final String playerName;
  final String dismissalReason;

  OutModel({required this.playerName, required this.dismissalReason});
}

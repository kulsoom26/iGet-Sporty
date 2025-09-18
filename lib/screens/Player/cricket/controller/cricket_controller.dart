import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sporty_app/custom_widgets/dialogs.dart';
import 'package:sporty_app/models/cricket_player_model.dart';

class CricketController extends GetxController {
  var currentInnings = 1.obs;
  var matchFormat = ''.obs;
  var overs = ''.obs;
  var ballType = ''.obs;
  var tossWonBy = ''.obs;
  var tossDecision = ''.obs;
  var teamAName = ''.obs;
  var teamBName = ''.obs;
  var teamAImage = Rxn<XFile>();
  var teamBImage = Rxn<XFile>();
  var teamAPlayers = <CricketPlayerModel>[].obs;
  var teamBPlayers = <CricketPlayerModel>[].obs;
  var selectedTeam = ''.obs;
  var selectedTeamPlayers = ''.obs;
  var displayedPlayers = <CricketPlayerModel>[].obs;
  var battingTeam = <CricketPlayerModel>[].obs;
  var bowlingTeam = <CricketPlayerModel>[].obs;
  var firstInningsPartnerships = <PartnershipModel>[].obs;
  var secondInningsPartnerships = <PartnershipModel>[].obs;
  var currentBatters = <BatterModel>[].obs;
  var currentBowler = Rxn<BowlerModel>();
  var partnershipRuns = 0.obs;
  var partnershipBalls = 0.obs;
  var totalOvers = 0.obs;
  var ballsInCurrentOver = 0.obs;
  var outs = <OutModel>[].obs;
  var firstInningsOuts = 0.obs;
  var secondInningsOuts = 0.obs;
  var firstInningsBatters = <BatterModel>[].obs;
  var secondInningsBatters = <BatterModel>[].obs;
  var firstInningsBowlers = <BowlerModel>[].obs;
  var secondInningsBowlers = <BowlerModel>[].obs;
  var totalFirstInningsRuns = 0.obs;
  var totalSecondInningsRuns = 0.obs;
  var requiredRuns = 0.obs;
  var requiredRunRate = 0.0.obs;
  var remainingBalls = 0.obs;
  var selectedTeamStats = ''.obs;
  var isMatchEnded = false.obs;

  final ImagePicker _picker = ImagePicker();

  void pickTeamImage(String team) async {
    if (team == 'A') {
      teamAImage.value = await _picker.pickImage(source: ImageSource.gallery);
    } else {
      teamBImage.value = await _picker.pickImage(source: ImageSource.gallery);
    }
    update();
  }

  void setTeamName(String name, String team) {
    if (team == 'A') {
      teamAName.value = name;
    } else {
      teamBName.value = name;
    }
  }

  void setMatchFormat(String format, String over, String ball) {
    matchFormat.value = format;
    overs.value = over;
    ballType.value = ball;
  }

  void setToss(String team, String decision) {
    tossWonBy.value = team;
    tossDecision.value = decision;
  }

  bool validateSelection() {
    return matchFormat.isNotEmpty &&
        overs.isNotEmpty &&
        ballType.isNotEmpty &&
        tossWonBy.isNotEmpty &&
        tossDecision.isNotEmpty &&
        teamAName.isNotEmpty &&
        teamBName.isNotEmpty;
  }

  void addPlayerToTeam(CricketPlayerModel player) {
    if (selectedTeam.value == teamAName.value) {
      if (teamAPlayers.length < 11) {
        teamAPlayers.add(player);
      }
    } else if (selectedTeam.value == teamBName.value) {
      if (teamBPlayers.length < 11) {
        teamBPlayers.add(player);
      }
    }
    update();
  }

  String getBattingTeamName() {
    if (currentInnings.value == 1) {
      return tossDecision.value == 'Bat'
          ? tossWonBy.value
          : (tossWonBy.value == teamAName.value
              ? teamBName.value
              : teamAName.value);
    } else {
      return tossDecision.value == 'Bat'
          ? (tossWonBy.value == teamAName.value
              ? teamBName.value
              : teamAName.value)
          : tossWonBy.value;
    }
  }

  List<CricketPlayerModel> getBatsmenForSelectedTeam() {
    return selectedTeam.value == teamAName.value
        ? teamAPlayers
            .where((player) => player.playerType == 'Batsman')
            .toList()
        : teamBPlayers
            .where((player) => player.playerType == 'Batsman')
            .toList();
  }

  List<CricketPlayerModel> getBowlersForSelectedTeam() {
    return selectedTeam.value == teamAName.value
        ? teamAPlayers.where((player) => player.playerType == 'Bowler').toList()
        : teamBPlayers
            .where((player) => player.playerType == 'Bowler')
            .toList();
  }

  bool validateTeams() {
    return teamAPlayers.length == 3 && teamBPlayers.length == 3;
  }

  void selectBattingAndBowlingTeams() {
    if (currentBatters.isNotEmpty && currentBowler.value != null) {
      return;
    }

    if (tossDecision.value == 'Bat') {
      if (tossWonBy.value == teamAName.value) {
        battingTeam.assignAll(teamAPlayers);
        bowlingTeam.assignAll(teamBPlayers);
      } else {
        battingTeam.assignAll(teamBPlayers);
        bowlingTeam.assignAll(teamAPlayers);
      }
    } else {
      if (tossWonBy.value == teamAName.value) {
        bowlingTeam.assignAll(teamAPlayers);
        battingTeam.assignAll(teamBPlayers);
      } else {
        bowlingTeam.assignAll(teamBPlayers);
        battingTeam.assignAll(teamAPlayers);
      }
    }

    _initializeBattersAndBowler();
  }

  void _initializeBattersAndBowler() {
    if (battingTeam.isNotEmpty) {
      currentBatters.assignAll([
        BatterModel(playerName: battingTeam[0].playerName, isOnStrike: true),
        BatterModel(playerName: battingTeam[1].playerName, isOnStrike: false),
      ]);

      if (currentInnings.value == 1) {
        firstInningsBatters.assignAll(currentBatters);
      } else {
        secondInningsBatters.assignAll(currentBatters);
      }
    }

    if (bowlingTeam.isNotEmpty) {
      currentBowler.value = BowlerModel(playerName: bowlingTeam[0].playerName);

      if (currentInnings.value == 1) {
        firstInningsBowlers.add(currentBowler.value!);
      } else {
        secondInningsBowlers.add(currentBowler.value!);
      }
    }
  }

  void updateScore(int runs, BuildContext context) {
    BatterModel onStrikeBatter =
        currentBatters.firstWhere((b) => b.isOnStrike.value);
    onStrikeBatter.runs += runs;
    onStrikeBatter.ballsFaced += 1;
    partnershipRuns.value += runs;
    partnershipBalls.value += 1;

    onStrikeBatter.calculateStrikeRate();
    if (currentInnings.value == 1) {
      firstInningsBatters.assignAll(currentBatters);
    } else {
      secondInningsBatters.assignAll(currentBatters);
    }

    if (currentInnings.value == 1) {
      totalFirstInningsRuns.value += runs;
    } else {
      totalSecondInningsRuns.value += runs;
    }

    if (currentInnings.value == 2) {
      updateRequiredStats();
    }

    if (runs == 4) {
      onStrikeBatter.fours += 1;
    } else if (runs == 6) {
      onStrikeBatter.sixes += 1;
    }

    currentBowler.value!.runsConceded += runs;
    ballsInCurrentOver.value += 1;

    if (ballsInCurrentOver.value == 6) {
      totalOvers.value += 1;
      ballsInCurrentOver.value = 0;
      if (currentInnings.value == 1) {
        firstInningsBowlers.add(currentBowler.value!);
      } else {
        secondInningsBowlers.add(currentBowler.value!);
      }
      switchStrike();
      currentBowler.value!.overs += 1;

      Get.back();
      DialogHelper.showPlayerSelectionDialog(context, 'Bowler', '');
    }

    currentBowler.value!.calculateEconomy();

    if (totalOvers.value >= int.parse(overs.value) || outs.length >= 10) {
      endInnings(context);
    }

    update();
  }

  void switchStrike() {
    for (var batter in currentBatters) {
      batter.isOnStrike.value = !batter.isOnStrike.value;
    }
  }

  void changeOnStrikeBatter(int index) {
    for (var i = 0; i < currentBatters.length; i++) {
      currentBatters[i].isOnStrike.value = false;
    }

    currentBatters[index].isOnStrike.value = true;
  }

  void changeBowler() {
    if (bowlingTeam.length > 1) {
      currentBowler.value = BowlerModel(playerName: bowlingTeam[1].playerName);
    }
    update();
  }

  void updateExtras(String type, int runs, BuildContext context) {
    if (type == 'Wide' || type == 'NB') {
      currentBowler.value!.runsConceded += runs;
      totalOvers.value = totalOvers.value;
      ballsInCurrentOver.value = ballsInCurrentOver.value;
    } else {
      ballsInCurrentOver.value += 1;
      if (ballsInCurrentOver.value == 6) {
        totalOvers.value += 1;
        ballsInCurrentOver.value = 0;
        if (currentInnings.value == 1) {
          firstInningsBowlers.add(currentBowler.value!);
        } else {
          secondInningsBowlers.add(currentBowler.value!);
        }
        switchStrike();
        currentBowler.value!.overs += 1;
        DialogHelper.showPlayerSelectionDialog(context, 'Bowler', '');
      }
    }

    partnershipRuns.value += runs;

    if (currentInnings.value == 1) {
      totalFirstInningsRuns.value += runs;
    } else {
      totalSecondInningsRuns.value += runs;
      updateRequiredStats();
    }

    update();
  }

  List<CricketPlayerModel> getPlayersForCurrentTeam() {
    return battingTeam;
  }

  List<CricketPlayerModel> getBowlingTeamPlayers() {
    return bowlingTeam;
  }

  void saveCurrentPartnership() {
    if (currentBatters.length >= 2) {
      final BatterModel batter1 = currentBatters[0];
      final BatterModel batter2 = currentBatters[1];

      final newPartnership = PartnershipModel(
        player1Name: batter1.playerName,
        player2Name: batter2.playerName,
        partnershipRuns: partnershipRuns.value,
        partnershipBalls: partnershipBalls.value,
        player1Runs: batter1.runs,
        player1Balls: batter1.ballsFaced,
        player2Runs: batter2.runs,
        player2Balls: batter2.ballsFaced,
      );

      if (currentInnings.value == 1) {
        firstInningsPartnerships.add(newPartnership);
      } else {
        secondInningsPartnerships.add(newPartnership);
      }
    }
  }

  void markBatterOut() {
    int index = currentBatters.indexWhere((batter) => batter.isOnStrike.value);

    if (index != -1) {
      currentBatters[index].isOut.value = true;
    }
  }

  void addOut(String playerName, String dismissalReason) {
    outs.add(
        OutModel(playerName: playerName, dismissalReason: dismissalReason));
  }

  void replaceOutPlayer(CricketPlayerModel newPlayer, String dismissalReason) {
    saveCurrentPartnership();

    final outBatterIndex =
        currentBatters.indexWhere((batter) => batter.isOut.value == true);

    if (outBatterIndex != -1) {
      addOut(currentBatters[outBatterIndex].playerName, dismissalReason);

      currentBatters[outBatterIndex] = BatterModel(
        playerName: newPlayer.playerName,
        isOnStrike: true,
      );
    }

    partnershipRuns.value = 0;
    partnershipBalls.value = 0;

    update();
  }

  void replaceOutBowler(CricketPlayerModel newPlayer) {
    currentBowler.value = BowlerModel(
      playerName: newPlayer.playerName,
    );

    update();
  }

  void endInnings(BuildContext context) {
    saveCurrentPartnership();
    if (currentInnings.value == 1) {
      firstInningsOuts.value = outs.length;

      DialogHelper.showEndIningsDialog(context, endInnings: () {
        _startSecondInnings();
        Get.back();
        Get.back();
      });
    } else {
      secondInningsOuts.value = outs.length;
      isMatchEnded.value = true;
      Get.back();
      DialogHelper.showMatchEndedSheet(context);
    }
  }

  void _startSecondInnings() {
    if (tossDecision.value == 'Bat') {
      if (tossWonBy.value == teamAName.value) {
        battingTeam.assignAll(teamBPlayers);
        bowlingTeam.assignAll(teamAPlayers);
      } else {
        battingTeam.assignAll(teamAPlayers);
        bowlingTeam.assignAll(teamBPlayers);
      }
    } else {
      if (tossWonBy.value == teamAName.value) {
        battingTeam.assignAll(teamAPlayers);
        bowlingTeam.assignAll(teamBPlayers);
      } else {
        battingTeam.assignAll(teamBPlayers);
        bowlingTeam.assignAll(teamAPlayers);
      }
    }

    currentBatters.clear();
    outs.clear();
    partnershipRuns.value = 0;
    partnershipBalls.value = 0;
    totalOvers.value = 0;
    ballsInCurrentOver.value = 0;

    _initializeBattersAndBowler();

    currentInnings.value = 2;
  }

  void updateRequiredStats() {
    int currentRuns = totalSecondInningsRuns.value;

    int target = totalFirstInningsRuns.value;

    requiredRuns.value = target - currentRuns;

    int ballsBowled = (totalOvers.value * 6) + ballsInCurrentOver.value;
    int totalBallsInInnings = int.parse(overs.value) * 6;

    remainingBalls.value = totalBallsInInnings - ballsBowled;

    if (remainingBalls.value > 0) {
      requiredRunRate.value = requiredRuns.value / (remainingBalls.value / 6.0);
    } else {
      requiredRunRate.value = 0.0;
    }
  }
}

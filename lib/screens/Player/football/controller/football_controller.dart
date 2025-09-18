import 'dart:async';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/cricket_player_model.dart';
import 'package:sporty_app/models/football_player.dart';

class FootballController extends GetxController {
  var matchFormat = ''.obs;
  var duration = ''.obs;
  var ballType = ''.obs;
  var kickOff = ''.obs;
  var teamAName = ''.obs;
  var teamBName = ''.obs;
  var teamAImage = Rxn<XFile>();
  var teamBImage = Rxn<XFile>();
  var teamAPlayers = <CricketPlayerModel>[].obs;
  var teamBPlayers = <CricketPlayerModel>[].obs;
  var selectedTeam = ''.obs;
  final ImagePicker _picker = ImagePicker();
  var matchTimer = '00:00'.obs;
  Timer? _timer;
  int _elapsedTimeInSeconds = 0;
  var teamAStats = TeamStats(teamName: 'Team A').obs;
  var teamBStats = TeamStats(teamName: 'Team B').obs;
  var selectedTeamPlayers = ''.obs;
  var displayedPlayers = <CricketPlayerModel>[].obs;
  var eventLogs = <FootballEvent>[].obs;
  var teamAScore = 0.obs;
  var teamBScore = 0.obs;
  var selectedFoulType = RxnString();
  var selectedOutPlayer = Rxn<CricketPlayerModel>();
  var selectedInPlayer = Rxn<CricketPlayerModel>();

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

  void setMatchFormat(String format, String matchDuration, String ball) {
    matchFormat.value = format;
    duration.value = matchDuration;
    ballType.value = ball;
  }

  bool validateSelection() {
    return matchFormat.isNotEmpty &&
        duration.isNotEmpty &&
        ballType.isNotEmpty &&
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

  bool validateTeams() {
    return teamAPlayers.length >= 3 && teamBPlayers.length == 3;
  }

  void startMatchTimer() {
    int matchDurationInSeconds = duration.value == 'Custom'
        ? -1
        : int.tryParse(duration.value) != null
            ? int.parse(duration.value) * 60
            : 0;

    if (matchDurationInSeconds > 0) {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        _elapsedTimeInSeconds++;
        int minutes = _elapsedTimeInSeconds ~/ 60;
        int seconds = _elapsedTimeInSeconds % 60;
        matchTimer.value =
            '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

        if (_elapsedTimeInSeconds >= matchDurationInSeconds) {
          stopMatchTimer();
        }
      });
    } else if (duration.value == 'Custom') {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        _elapsedTimeInSeconds++;
        int minutes = _elapsedTimeInSeconds ~/ 60;
        int seconds = _elapsedTimeInSeconds % 60;
        matchTimer.value =
            '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
      });
    }
  }

  void stopMatchTimer() {
    _timer?.cancel();
    resetMatch();
  }

  void clearFoulType() {
    selectedFoulType.value = null;
  }

  void setFoulType(String foulType) {
    selectedFoulType.value = foulType;
  }

  void logEvent(String eventType, String team, {String playerName = ''}) {
    var event = FootballEvent(
      eventType: eventType,
      team: team,
      player: playerName,
      time: matchTimer.value,
    );

    eventLogs.add(event);
    if (team == 'A') {
      teamAStats.value.addEvent(event);
    } else {
      teamBStats.value.addEvent(event);
    }

    if (eventType == 'Foul' && selectedFoulType.value != null) {
      var foulTypeEvent = FootballEvent(
        eventType: selectedFoulType.value!,
        team: team,
        player: playerName,
        time: matchTimer.value,
      );

      eventLogs.add(foulTypeEvent);

      if (team == 'A') {
        teamAStats.value.addEvent(foulTypeEvent);
      } else {
        teamBStats.value.addEvent(foulTypeEvent);
      }

      clearFoulType();
    }

    if (eventType == 'Goal') {
      if (team == 'A') {
        teamAScore.value++;
      } else {
        teamBScore.value++;
      }
    }
  }

  void setOutPlayer(CricketPlayerModel player) {
    selectedOutPlayer.value = player;
  }

  void setInPlayer(CricketPlayerModel player) {
    selectedInPlayer.value = player;
  }

  void logSubstitution(String team) {
    if (selectedOutPlayer.value != null && selectedInPlayer.value != null) {
      var substitutionEvent = FootballEvent(
        eventType: 'Substitution',
        team: team,
        player:
            '${selectedOutPlayer.value!.playerName} -> ${selectedInPlayer.value!.playerName}',
        time: matchTimer.value,
      );

      eventLogs.add(substitutionEvent);

      selectedOutPlayer.value = null;
      selectedInPlayer.value = null;
      update();
    }
  }

  void resetMatch() {
    stopMatchTimer();
    _elapsedTimeInSeconds = 0;
    matchTimer.value = '00:00';
    showCustomSnackbar('Alert', 'Match time has ended');
  }
}

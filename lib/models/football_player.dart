class FootballEvent {
  String eventType;
  String team;
  final String time;
  String? player;

  FootballEvent({
    required this.eventType,
    required this.team,
    required this.time,
    this.player,
  });
}

class TeamStats {
  String teamName;
  int goals = 0;
  int fouls = 0;
  int assists = 0;
  int corners = 0;
  int penalties = 0;
  int freeKicks = 0;
  int tackles = 0;
  int throws = 0;
  int yellowCards = 0;
  int redCards = 0;
  List<FootballEvent> events = [];

  TeamStats({required this.teamName});

  void addEvent(FootballEvent event) {
    events.add(event);
    switch (event.eventType) {
      case 'Goal':
        goals++;
        break;
      case 'Foul':
        fouls++;
        break;
      case 'Yellow Card':
        yellowCards++;
        break;
      case 'Red Card':
        redCards++;
        break;
      case 'Assist':
        assists++;
        break;
      case 'Corner':
        corners++;
        break;
      case 'Penalty':
        penalties++;
        break;
      case 'Free Kick':
        freeKicks++;
        break;
      case 'Tackle':
        tackles++;
        break;
      case 'Throw':
        throws++;
        break;
    }
  }
}

class StatModel {
  final String title;
  final int teamAValue;
  final int teamBValue;

  StatModel(this.title, this.teamAValue, this.teamBValue);
}

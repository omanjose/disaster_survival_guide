enum DisasterType {
  earthquake,
  flood,
  fire,
  hurricane,
  tornado,
  tsunami,
  wildfire,
  blizzard,
  heatWave,
  pandemic,
}

extension DisasterTypeExtension on DisasterType {
  String get displayName {
    switch (this) {
      case DisasterType.earthquake:
        return 'Earthquake';
      case DisasterType.flood:
        return 'Flood';
      case DisasterType.fire:
        return 'Fire';
      case DisasterType.hurricane:
        return 'Hurricane';
      case DisasterType.tornado:
        return 'Tornado';
      case DisasterType.tsunami:
        return 'Tsunami';
      case DisasterType.wildfire:
        return 'Wildfire';
      case DisasterType.blizzard:
        return 'Blizzard';
      case DisasterType.heatWave:
        return 'Heat Wave';
      case DisasterType.pandemic:
        return 'Pandemic';
    }
  }

  String get icon {
    switch (this) {
      case DisasterType.earthquake:
        return '🏚️';
      case DisasterType.flood:
        return '🌊';
      case DisasterType.fire:
        return '🔥';
      case DisasterType.hurricane:
        return '🌀';
      case DisasterType.tornado:
        return '🌪️';
      case DisasterType.tsunami:
        return '🌊';
      case DisasterType.wildfire:
        return '🔥';
      case DisasterType.blizzard:
        return '❄️';
      case DisasterType.heatWave:
        return '☀️';
      case DisasterType.pandemic:
        return '🦠';
    }
  }

  String get color {
    switch (this) {
      case DisasterType.earthquake:
        return 'brown';
      case DisasterType.flood:
        return 'blue';
      case DisasterType.fire:
        return 'red';
      case DisasterType.hurricane:
        return 'darkBlue';
      case DisasterType.tornado:
        return 'gray';
      case DisasterType.tsunami:
        return 'teal';
      case DisasterType.wildfire:
        return 'orange';
      case DisasterType.blizzard:
        return 'lightBlue';
      case DisasterType.heatWave:
        return 'yellow';
      case DisasterType.pandemic:
        return 'purple';
    }
  }
}
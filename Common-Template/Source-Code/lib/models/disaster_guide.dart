import 'package:material_ui/material_ui.dart';

class DisasterGuide {
  const DisasterGuide({
    required this.id,
    required this.title,
    required this.summary,
    required this.icon,
    required this.accentColor,
    required this.beforeSteps,
    required this.duringSteps,
    required this.afterSteps,
    this.precautions = const [
      'Keep your emergency kit accessible and updated.',
      'Monitor official local weather and safety advisories.',
    ],
    this.dos = const [
      'Stay calm and follow official evacuation orders.',
      'Check on family members and vulnerable neighbors.',
    ],
    this.donts = const [
      'Do not spread unverified rumors or panic.',
      'Do not take unnecessary risks in hazardous zones.',
    ],
  });

  final String id;
  final String title;
  final String summary;
  final IconData icon;
  final Color accentColor;
  final List<String> beforeSteps;
  final List<String> duringSteps;
  final List<String> afterSteps;
  final List<String> precautions;
  final List<String> dos;
  final List<String> donts;

  static const List<DisasterGuide> defaults = [
    DisasterGuide(
      id: 'floods',
      title: 'Floods',
      summary: 'Rising water, flash floods & drainage safety',
      icon: Icons.flood_outlined,
      accentColor: Color(0xFF0284C7),
      beforeSteps: [
        'Move important documents and electronics to higher shelves.',
        'Store at least 3 days of drinking water and dry food.',
        'Know your nearest elevated shelter and evacuation route.',
      ],
      duringSteps: [
        'Evacuate immediately when authorities issue a flood warning.',
        'Never walk, swim, or drive through moving floodwater.',
        'Turn off main power and gas if instructed and safe to do so.',
      ],
      afterSteps: [
        'Wait for official clearance before returning home.',
        'Avoid standing water due to electrical and contamination risks.',
        'Boil or purify tap water until declared safe.',
      ],
    ),
    DisasterGuide(
      id: 'earthquakes',
      title: 'Earthquakes',
      summary: 'Drop, Cover, and Hold On protocol',
      icon: Icons.public_outlined,
      accentColor: Color(0xFF0B1F3A),
      beforeSteps: [
        'Secure heavy furniture, water heaters, and glass items.',
        'Identify safe spots under sturdy tables away from windows.',
        'Keep shoes and a flashlight beside every bed.',
      ],
      duringSteps: [
        'Drop to your hands and knees, Cover your head, and Hold On.',
        'Stay indoors away from glass, shelves, and exterior walls.',
        'If outdoors, move to an open area away from buildings and wires.',
      ],
      afterSteps: [
        'Expect aftershocks and stay alert.',
        'Check for gas leaks and structural damage before re-entering.',
        'Use text messages instead of calls to keep lines clear.',
      ],
    ),
    DisasterGuide(
      id: 'cyclones',
      title: 'Cyclones',
      summary: 'High winds, storm surge & heavy rain prep',
      icon: Icons.cyclone_outlined,
      accentColor: Color(0xFF0D9488),
      beforeSteps: [
        'Board or tape windows and secure loose outdoor objects.',
        'Charge power banks, phones, and emergency radios.',
        'Review coastal or low-lying evacuation notices early.',
      ],
      duringSteps: [
        'Stay inside an interior windowless room on the lowest safe floor.',
        'Do not go outside during the calm eye of the storm.',
        'Monitor official weather bulletins continuously.',
      ],
      afterSteps: [
        'Watch for downed power lines and damaged trees.',
        'Report hazards to local emergency services.',
        'Check on neighbors, especially elderly or vulnerable residents.',
      ],
    ),
    DisasterGuide(
      id: 'fires',
      title: 'Fires',
      summary: 'Home fire prevention & safe evacuation',
      icon: Icons.local_fire_department_outlined,
      accentColor: Color(0xFFDC2626),
      beforeSteps: [
        'Install smoke alarms and test them monthly.',
        'Keep a working fire extinguisher near the kitchen.',
        'Practice two exit routes from every room.',
      ],
      duringSteps: [
        'Stay low beneath smoke and crawl to the nearest exit.',
        'Check doors for heat with the back of your hand before opening.',
        'Use stairs only — never elevators.',
      ],
      afterSteps: [
        'Call emergency services from outside and never re-enter.',
        'Seek medical care for smoke inhalation or burns immediately.',
        'Wait for firefighters to declare the building safe.',
      ],
    ),
    DisasterGuide(
      id: 'landslides',
      title: 'Landslides',
      summary: 'Slope stability, mudslides & heavy rain alerts',
      icon: Icons.terrain_outlined,
      accentColor: Color(0xFF92400E),
      beforeSteps: [
        'Learn if your area has a history of slope movement.',
        'Keep drainage channels around your home clear.',
        'Prepare a grab-and-go bag during prolonged monsoon rains.',
      ],
      duringSteps: [
        'Move quickly away from the path of a landslide or debris flow.',
        'Listen for unusual rumbling or cracking trees.',
        'Avoid river valleys and low-lying channels.',
      ],
      afterSteps: [
        'Stay away from the slide area due to risk of secondary slides.',
        'Watch for flooded roads and broken utility lines.',
        'Report damaged roads and buildings to local authorities.',
      ],
    ),
    DisasterGuide(
      id: 'thunderstorms',
      title: 'Thunderstorms',
      summary: 'Lightning safety & surge protection',
      icon: Icons.thunderstorm_outlined,
      accentColor: Color(0xFF1D4ED8),
      beforeSteps: [
        'Trim overhanging tree branches near roofs and power lines.',
        'Unplug sensitive electronics when severe storms approach.',
        'Bring pets and loose outdoor gear indoors.',
      ],
      duringSteps: [
        'Follow "When thunder roars, go indoors."',
        'Avoid corded phones, plumbing, and tall isolated trees.',
        'Wait at least 30 minutes after the last thunder before going out.',
      ],
      afterSteps: [
        'Avoid flooded streets and downed utility cables.',
        'Check food safety if power was out for an extended time.',
        'Inspect roofs and gutters for wind or hail damage.',
      ],
    ),
    DisasterGuide(
      id: 'heatwaves',
      title: 'Heatwaves',
      summary: 'Hydration, cooling & heatstroke prevention',
      icon: Icons.wb_sunny_outlined,
      accentColor: Color(0xFFEA580C),
      beforeSteps: [
        'Check weather forecasts and identify nearby cooling centers.',
        'Stock extra drinking water and oral rehydration salts.',
        'Use curtains or shades to block direct afternoon sun.',
      ],
      duringSteps: [
        'Drink water regularly even if you do not feel thirsty.',
        'Avoid strenuous outdoor activity between 11 AM and 4 PM.',
        'Wear light, breathable clothing and check on older adults.',
      ],
      afterSteps: [
        'Continue hydrating and resting in cool spaces.',
        'Watch for signs of heatstroke: confusion, high fever, fainting.',
        'Call emergency services immediately for suspected heatstroke.',
      ],
    ),
  ];
}

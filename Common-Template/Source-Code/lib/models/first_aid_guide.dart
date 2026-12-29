import 'package:material_ui/material_ui.dart';

class FirstAidGuide {
  const FirstAidGuide({
    required this.id,
    required this.title,
    required this.summary,
    required this.icon,
    required this.accentColor,
    required this.steps,
    required this.warning,
  });

  final String id;
  final String title;
  final String summary;
  final IconData icon;
  final Color accentColor;
  final List<String> steps;
  final String warning;

  static const List<FirstAidGuide> defaults = [
    FirstAidGuide(
      id: 'burns',
      title: 'Burns',
      summary: 'Cool minor burns safely & protect skin',
      icon: Icons.local_fire_department_outlined,
      accentColor: Color(0xFFEA580C),
      steps: [
        'Move the person away from the heat source.',
        'Cool the burn under cool (not ice-cold) running water for 10–20 minutes.',
        'Remove rings or tight items near the burn before swelling starts.',
        'Cover loosely with a sterile, non-stick dressing.',
      ],
      warning: 'Do not apply ice, butter, or toothpaste. Seek urgent care for large or blistering burns.',
    ),
    FirstAidGuide(
      id: 'cuts',
      title: 'Cuts',
      summary: 'Clean minor wounds & prevent infection',
      icon: Icons.healing_outlined,
      accentColor: Color(0xFF0D9488),
      steps: [
        'Wash your hands thoroughly with soap and water.',
        'Rinse the cut gently with clean running water.',
        'Pat dry and apply a thin layer of antiseptic if available.',
        'Cover with a clean adhesive bandage or sterile gauze.',
      ],
      warning: 'Seek medical care for deep wounds, embedded debris, or signs of infection.',
    ),
    FirstAidGuide(
      id: 'bleeding',
      title: 'Bleeding',
      summary: 'Apply firm direct pressure immediately',
      icon: Icons.bloodtype_outlined,
      accentColor: Color(0xFFDC2626),
      steps: [
        'Wear gloves or use a clean barrier cloth if available.',
        'Apply firm, steady direct pressure to the wound with sterile gauze.',
        'Do not remove soaked dressings — add new layers on top.',
        'Keep the person calm, warm, and still.',
      ],
      warning: 'Call 108/112 immediately for severe, spurting, or uncontrolled bleeding.',
    ),
    FirstAidGuide(
      id: 'sprains',
      title: 'Sprains',
      summary: 'Follow the R.I.C.E. comfort protocol',
      icon: Icons.accessibility_new_outlined,
      accentColor: Color(0xFF0B1F3A),
      steps: [
        'Rest the injured joint and avoid putting weight on it.',
        'Ice the area wrapped in a cloth for 15–20 minutes.',
        'Compress gently with an elastic bandage (not too tight).',
        'Elevate the limb above heart level to reduce swelling.',
      ],
      warning: 'Seek X-ray evaluation if there is severe deformity or inability to move the joint.',
    ),
    FirstAidGuide(
      id: 'fainting',
      title: 'Fainting',
      summary: 'Support recovery & check breathing',
      icon: Icons.airline_seat_flat_outlined,
      accentColor: Color(0xFF1D4ED8),
      steps: [
        'Lay the person flat on their back on a safe surface.',
        'Elevate their legs about 12 inches if no injury is suspected.',
        'Loosen tight clothing around the neck and waist.',
        'Provide fresh air and offer water only once fully alert.',
      ],
      warning: 'Call emergency services if they do not wake within 1 minute or are not breathing.',
    ),
    FirstAidGuide(
      id: 'dehydration',
      title: 'Dehydration',
      summary: 'Rehydrate slowly & cool the body',
      icon: Icons.water_drop_outlined,
      accentColor: Color(0xFF0284C7),
      steps: [
        'Move the person to a shaded or air-conditioned area.',
        'Offer small, frequent sips of water or oral rehydration salts (ORS).',
        'Loosen excess clothing and place a cool damp cloth on the forehead.',
        'Monitor for improved alertness and urination.',
      ],
      warning: 'Seek immediate help for confusion, fainting, rapid pulse, or persistent vomiting.',
    ),
    FirstAidGuide(
      id: 'cpr',
      title: 'CPR Awareness',
      summary: 'Hands-only chest compression basics',
      icon: Icons.favorite_outline,
      accentColor: Color(0xFFBE123C),
      steps: [
        'Check scene safety and tap the person loudly to check responsiveness.',
        'If unresponsive and not breathing normally, call 108/112 immediately.',
        'Push hard and fast in the center of the chest (100–120 compressions/min).',
        'Allow the chest to recoil fully and continue until help or an AED arrives.',
      ],
      warning: 'Educational awareness only — take a certified CPR course for hands-on training.',
    ),
  ];
}

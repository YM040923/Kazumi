import 'package:flutter/material.dart';

const Map<String, Color> mediaThemePresetSeeds = {
  'blueCinema': Color(0xff3f7ee8),
  'midnightTeal': Color(0xff008b8b),
  'sakuraTheater': Color(0xffd95f8d),
  'amberStudio': Color(0xffd1811f),
};

Color resolveStoredThemeColor(String? storedValue) {
  final value = storedValue ?? 'default';
  if (value == 'default') {
    return Colors.green;
  }

  const presetPrefix = 'preset:';
  if (value.startsWith(presetPrefix)) {
    final presetId = value.substring(presetPrefix.length);
    return mediaThemePresetSeeds[presetId] ?? Colors.green;
  }

  try {
    return Color(int.parse(value, radix: 16));
  } on FormatException {
    return Colors.green;
  }
}

final List<Map<String, dynamic>> colorThemeTypes = [
  {'color': Colors.green, 'value': 'default', 'label': '默认'},
  {
    'color': mediaThemePresetSeeds['blueCinema']!,
    'value': 'preset:blueCinema',
    'label': '蓝调影院',
  },
  {
    'color': mediaThemePresetSeeds['midnightTeal']!,
    'value': 'preset:midnightTeal',
    'label': '深海剧场',
  },
  {
    'color': mediaThemePresetSeeds['sakuraTheater']!,
    'value': 'preset:sakuraTheater',
    'label': '樱粉放映',
  },
  {
    'color': mediaThemePresetSeeds['amberStudio']!,
    'value': 'preset:amberStudio',
    'label': '琥珀片场',
  },
  {'color': Colors.teal, 'label': '青色'},
  {'color': Colors.blue, 'label': '蓝色'},
  {'color': Colors.indigo, 'label': '靛蓝色'},
  {'color': const Color(0xff6750a4), 'label': '紫罗兰色'},
  {'color': Colors.pink, 'label': '粉红色'},
  {'color': Colors.yellow, 'label': '黄色'},
  {'color': Colors.orange, 'label': '橙色'},
  {'color': Colors.deepOrange, 'label': '深橙色'},
];

class ReaderSettings {
  bool darkMode;
  double fontSize;

  ReaderSettings({
    required this.darkMode,
    required this.fontSize,
  });

  Map<String, dynamic> toMap() => {
        'darkMode': darkMode ? 1 : 0,
        'fontSize': fontSize,
      };

  factory ReaderSettings.fromMap(Map<String, dynamic> m) => ReaderSettings(
        darkMode: (m['darkMode'] as int) == 1,
        fontSize: (m['fontSize'] as num).toDouble(),
      );
}

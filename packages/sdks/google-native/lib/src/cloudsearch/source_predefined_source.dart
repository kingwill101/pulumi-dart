import 'package:pulumi/pulumi.dart' as pulumi;

/// Predefined content source for Google Apps.
enum SourcePredefinedSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("NONE"),
  queryHistory("QUERY_HISTORY"),
  person("PERSON"),
  googleDrive("GOOGLE_DRIVE"),
  googleGmail("GOOGLE_GMAIL"),
  googleSites("GOOGLE_SITES"),
  googleGroups("GOOGLE_GROUPS"),
  googleCalendar("GOOGLE_CALENDAR"),
  googleKeep("GOOGLE_KEEP");

  static SourcePredefinedSource fromValue(String value) => switch (value) {
    "NONE" => .none,
    "QUERY_HISTORY" => .queryHistory,
    "PERSON" => .person,
    "GOOGLE_DRIVE" => .googleDrive,
    "GOOGLE_GMAIL" => .googleGmail,
    "GOOGLE_SITES" => .googleSites,
    "GOOGLE_GROUPS" => .googleGroups,
    "GOOGLE_CALENDAR" => .googleCalendar,
    "GOOGLE_KEEP" => .googleKeep,
    _ => throw ArgumentError('Unknown SourcePredefinedSource value: $value'),
  };
}

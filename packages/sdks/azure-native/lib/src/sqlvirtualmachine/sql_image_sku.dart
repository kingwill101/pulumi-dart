import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL Server edition type.
enum SqlImageSku(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  developer("Developer"),
  express("Express"),
  standard("Standard"),
  enterprise("Enterprise"),
  web("Web");

  static SqlImageSku fromValue(String value) => switch (value) {
    "Developer" => .developer,
    "Express" => .express,
    "Standard" => .standard,
    "Enterprise" => .enterprise,
    "Web" => .web,
    _ => throw ArgumentError('Unknown SqlImageSku value: $value'),
  };
}

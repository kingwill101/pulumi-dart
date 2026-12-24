import 'package:pulumi/pulumi.dart' as pulumi;

/// State of FTP / FTPS service
enum FtpsState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allAllowed("AllAllowed"),
  ftpsOnly("FtpsOnly"),
  disabled("Disabled");

  static FtpsState fromValue(String value) => switch (value) {
    "AllAllowed" => .allAllowed,
    "FtpsOnly" => .ftpsOnly,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown FtpsState value: $value'),
  };
}

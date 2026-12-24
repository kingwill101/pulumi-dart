import 'package:pulumi/pulumi.dart' as pulumi;

/// An enum that represents the format of the local timestamp property that needs to be set.
enum LocalTimestampFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEmbedded("Embedded");

  static LocalTimestampFormat fromValue(String value) => switch (value) {
    "Embedded" => .valueEmbedded,
    _ => throw ArgumentError('Unknown LocalTimestampFormat value: $value'),
  };
}

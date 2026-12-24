import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of API this fleetspace belongs to. Acceptable values: 'NoSQL'
enum FleetspaceApiKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNoSQL("NoSQL");

  static FleetspaceApiKind fromValue(String value) => switch (value) {
    "NoSQL" => .valueNoSQL,
    _ => throw ArgumentError('Unknown FleetspaceApiKind value: $value'),
  };
}

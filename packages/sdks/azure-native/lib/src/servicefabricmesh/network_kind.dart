import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of a Service Fabric container network.
enum NetworkKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLocal("Local");

  static NetworkKind fromValue(String value) => switch (value) {
    "Local" => .valueLocal,
    _ => throw ArgumentError('Unknown NetworkKind value: $value'),
  };
}

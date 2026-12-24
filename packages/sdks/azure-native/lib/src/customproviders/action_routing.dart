import 'package:pulumi/pulumi.dart' as pulumi;

/// The routing types that are supported for action requests.
enum ActionRouting(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueProxy("Proxy");

  static ActionRouting fromValue(String value) => switch (value) {
    "Proxy" => .valueProxy,
    _ => throw ArgumentError('Unknown ActionRouting value: $value'),
  };
}

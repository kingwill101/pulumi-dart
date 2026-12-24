import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of service (Stateless or Stateful).
enum ServiceKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStateless("Stateless"),
  valueStateful("Stateful");

  static ServiceKind fromValue(String value) => switch (value) {
    "Stateless" => .valueStateless,
    "Stateful" => .valueStateful,
    _ => throw ArgumentError('Unknown ServiceKind value: $value'),
  };
}

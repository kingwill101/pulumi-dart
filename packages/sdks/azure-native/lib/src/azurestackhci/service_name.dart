import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of the service.
enum ServiceName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWAC("WAC");

  static ServiceName fromValue(String value) => switch (value) {
    "WAC" => .valueWAC,
    _ => throw ArgumentError('Unknown ServiceName value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the backend. A backend can be either Single or Pool.
enum BackendType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSingle("Single"),
  valuePool("Pool");

  static BackendType fromValue(String value) => switch (value) {
    "Single" => .valueSingle,
    "Pool" => .valuePool,
    _ => throw ArgumentError('Unknown BackendType value: $value'),
  };
}

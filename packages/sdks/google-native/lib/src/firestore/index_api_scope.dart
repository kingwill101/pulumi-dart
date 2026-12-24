import 'package:pulumi/pulumi.dart' as pulumi;

/// The API scope supported by this index.
enum IndexApiScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  anyApi("ANY_API"),
  datastoreModeApi("DATASTORE_MODE_API");

  static IndexApiScope fromValue(String value) => switch (value) {
    "ANY_API" => .anyApi,
    "DATASTORE_MODE_API" => .datastoreModeApi,
    _ => throw ArgumentError('Unknown IndexApiScope value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of enclave requested on the elastic pool.
enum AlwaysEncryptedEnclaveType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valueVBS("VBS");

  static AlwaysEncryptedEnclaveType fromValue(String value) => switch (value) {
    "Default" => .valueDefault,
    "VBS" => .valueVBS,
    _ => throw ArgumentError(
      'Unknown AlwaysEncryptedEnclaveType value: $value',
    ),
  };
}

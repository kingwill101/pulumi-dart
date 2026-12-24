import 'package:pulumi/pulumi.dart' as pulumi;

/// script execution parameter type
enum ScriptExecutionParameterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  value("Value"),
  secureValue("SecureValue"),
  credential("Credential");

  static ScriptExecutionParameterType fromValue(String value) =>
      switch (value) {
        "Value" => .value,
        "SecureValue" => .secureValue,
        "Credential" => .credential,
        _ => throw ArgumentError(
          'Unknown ScriptExecutionParameterType value: $value',
        ),
      };
}

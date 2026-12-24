import 'package:pulumi/pulumi.dart' as pulumi;

/// Re-Do Operation
enum OperationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueRegister("Register"),
  valueReregister("Reregister"),
  valueRehydrate("Rehydrate");

  static OperationType fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "Register" => .valueRegister,
    "Reregister" => .valueReregister,
    "Rehydrate" => .valueRehydrate,
    _ => throw ArgumentError('Unknown OperationType value: $value'),
  };
}

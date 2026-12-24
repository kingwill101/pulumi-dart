import 'package:pulumi/pulumi.dart' as pulumi;

/// The option whether validate the exemption is at or under the assignment scope.
enum AssignmentScopeValidation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valueDoNotValidate("DoNotValidate");

  static AssignmentScopeValidation fromValue(String value) => switch (value) {
    "Default" => .valueDefault,
    "DoNotValidate" => .valueDoNotValidate,
    _ => throw ArgumentError('Unknown AssignmentScopeValidation value: $value'),
  };
}

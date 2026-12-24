import 'package:pulumi/pulumi.dart' as pulumi;

/// The validity of the contact. A contact is considered valid if it is the correct recipient for notifications for a particular resource.
enum ContactValidationState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  validationStateUnspecified("VALIDATION_STATE_UNSPECIFIED"),
  valid("VALID"),
  invalid("INVALID");

  static ContactValidationState fromValue(String value) => switch (value) {
    "VALIDATION_STATE_UNSPECIFIED" => .validationStateUnspecified,
    "VALID" => .valid,
    "INVALID" => .invalid,
    _ => throw ArgumentError('Unknown ContactValidationState value: $value'),
  };
}

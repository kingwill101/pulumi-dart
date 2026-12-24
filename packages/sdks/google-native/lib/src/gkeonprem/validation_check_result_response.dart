// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ValidationCheckResult defines the details about the validation check.
class const ValidationCheckResultResponse({
  /// The category of the validation.
  required final pulumi.Input<String> category,

  /// The description of the validation check.
  required final pulumi.Input<String> description,

  /// Detailed failure information, which might be unformatted.
  required final pulumi.Input<String> details,

  /// A human-readable message of the check failure.
  required final pulumi.Input<String> reason,

  /// The validation check state.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'description': description,
      'details': details,
      'reason': reason,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      details: pulumi.decodeInput(map['details'], pulumi.decodeString),
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}

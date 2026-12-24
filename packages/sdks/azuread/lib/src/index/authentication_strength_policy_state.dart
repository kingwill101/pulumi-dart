// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AuthenticationStrengthPolicy resources.
class const AuthenticationStrengthPolicyState({
  /// List of allowed authentication methods for this authentication strength policy.
  final pulumi.Input<List<String>?>? allowedCombinations,

  /// The description for this authentication strength policy.
  final pulumi.Input<String?>? description,

  /// The friendly name for this authentication strength policy.
  final pulumi.Input<String?>? displayName,

  /// The object ID of the authentication strength policy.
  final pulumi.Input<String?>? objectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedCombinations': ?allowedCombinations,
      'description': ?description,
      'displayName': ?displayName,
      'objectId': ?objectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedCombinations: pulumi.decodeOptionalInput(
        map['allowedCombinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
    );
  }
}

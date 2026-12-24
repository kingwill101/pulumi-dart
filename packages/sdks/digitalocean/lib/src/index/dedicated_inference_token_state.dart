// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DedicatedInferenceToken resources.
class const DedicatedInferenceTokenState({
  /// The date and time when the token was created.
  final pulumi.Input<String?>? createdAt,

  /// The ID of the dedicated inference endpoint this token belongs to. Changing this forces a new resource.
  final pulumi.Input<String?>? dedicatedInferenceId,

  /// A human-readable name for the token. Changing this forces a new resource.
  final pulumi.Input<String?>? name,

  /// (Sensitive) The token value. Only available immediately after creation and not retrievable afterwards.
  final pulumi.Input<String?>? token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'dedicatedInferenceId': ?dedicatedInferenceId,
      'name': ?name,
      'token': ?token,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      dedicatedInferenceId: pulumi.decodeOptionalInput(
        map['dedicatedInferenceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
    );
  }
}

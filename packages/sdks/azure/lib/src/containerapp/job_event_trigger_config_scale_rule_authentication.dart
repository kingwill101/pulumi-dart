// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobEventTriggerConfigScaleRuleAuthentication({
  /// Name of the secret from which to pull the auth params.
  required final pulumi.Input<String> secretName,

  /// Trigger Parameter that uses the secret.
  required final pulumi.Input<String> triggerParameter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretName': secretName,
      'triggerParameter': triggerParameter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretName: pulumi.decodeInput(map['secretName'], pulumi.decodeString),
      triggerParameter: pulumi.decodeInput(
        map['triggerParameter'],
        pulumi.decodeString,
      ),
    );
  }
}

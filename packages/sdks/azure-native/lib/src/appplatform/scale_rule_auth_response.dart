// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Auth Secrets for Azure Spring Apps App Instance Scale Rule
class const ScaleRuleAuthResponse({
  /// Name of the Azure Spring Apps App Instance secret from which to pull the auth params.
  final pulumi.Input<String?>? secretRef,

  /// Trigger Parameter that uses the secret
  final pulumi.Input<String?>? triggerParameter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretRef': ?secretRef,
      'triggerParameter': ?triggerParameter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretRef: pulumi.decodeOptionalInput(
        map['secretRef'],
        pulumi.decodeString,
      ),
      triggerParameter: pulumi.decodeOptionalInput(
        map['triggerParameter'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfigPodToleration({
  /// Matches a taint effect.
  required final pulumi.Input<String> effect,

  /// Matches a taint key (not necessarily unique).
  required final pulumi.Input<String> key,

  /// Matches a taint operator.
  required final pulumi.Input<String> operator,

  /// Matches a taint value.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effect': effect,
      'key': key,
      'operator': operator,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effect: pulumi.decodeInput(map['effect'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}

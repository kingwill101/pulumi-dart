// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleSourceCustomPolicyDetails({
  /// The boolean expression for enabling debug logging for your Config Custom Policy rule. The default value is `false`.
  final pulumi.Input<bool?>? enableDebugLogDelivery,

  /// The runtime system for your Config Custom Policy rule. Guard is a policy-as-code language that allows you to write policies that are enforced by Config Custom Policy rules. For more information about Guard, see the [Guard GitHub Repository](https://github.com/aws-cloudformation/cloudformation-guard).
  required final pulumi.Input<String> policyRuntime,

  /// The policy definition containing the logic for your Config Custom Policy rule.
  required final pulumi.Input<String> policyText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableDebugLogDelivery': ?enableDebugLogDelivery,
      'policyRuntime': policyRuntime,
      'policyText': policyText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableDebugLogDelivery: pulumi.decodeOptionalInput(
        map['enableDebugLogDelivery'],
        pulumi.decodeBool,
      ),
      policyRuntime: pulumi.decodeInput(
        map['policyRuntime'],
        pulumi.decodeString,
      ),
      policyText: pulumi.decodeInput(map['policyText'], pulumi.decodeString),
    );
  }
}

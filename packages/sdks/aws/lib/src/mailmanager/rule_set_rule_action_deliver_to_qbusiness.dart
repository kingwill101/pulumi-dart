// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleSetRuleActionDeliverToQBusiness({
  /// Policy applied when the action fails.
  final pulumi.Input<String?>? actionFailurePolicy,

  /// Q Business application identifier.
  required final pulumi.Input<String> applicationId,

  /// Q Business index identifier.
  required final pulumi.Input<String> indexId,

  /// ARN of the IAM role used to deliver the email.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionFailurePolicy': ?actionFailurePolicy,
      'applicationId': applicationId,
      'indexId': indexId,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionFailurePolicy: pulumi.decodeOptionalInput(
        map['actionFailurePolicy'],
        pulumi.decodeString,
      ),
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      indexId: pulumi.decodeInput(map['indexId'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}

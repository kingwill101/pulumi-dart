// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesBotControlRuleSet({
  final pulumi.Input<bool?>? enableMachineLearning,
  required final pulumi.Input<String> inspectionLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableMachineLearning': ?enableMachineLearning,
      'inspectionLevel': inspectionLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableMachineLearning: pulumi.decodeOptionalInput(
        map['enableMachineLearning'],
        pulumi.decodeBool,
      ),
      inspectionLevel: pulumi.decodeInput(
        map['inspectionLevel'],
        pulumi.decodeString,
      ),
    );
  }
}

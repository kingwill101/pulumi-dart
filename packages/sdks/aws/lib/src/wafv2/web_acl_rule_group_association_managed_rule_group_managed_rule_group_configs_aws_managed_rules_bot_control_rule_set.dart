// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesBotControlRuleSet({
  /// Applies only to the targeted inspection level. Determines whether to use machine learning (ML) to analyze your web traffic for bot-related activity. Defaults to `false`.
  final pulumi.Input<bool?>? enableMachineLearning,

  /// Inspection level to use for the Bot Control rule group.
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

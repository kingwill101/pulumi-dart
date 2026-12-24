// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomationRuleV2Criteria({
  /// JSON-encoded OCSF finding criteria for the rule. See the [AWS API Reference](https://docs.aws.amazon.com/securityhub/1.0/APIReference/API_OcsfFindingFilters.html) for details.
  required final pulumi.Input<String> ocsfFindingCriteriaJson,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ocsfFindingCriteriaJson': ocsfFindingCriteriaJson,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ocsfFindingCriteriaJson: pulumi.decodeInput(
        map['ocsfFindingCriteriaJson'],
        pulumi.decodeString,
      ),
    );
  }
}

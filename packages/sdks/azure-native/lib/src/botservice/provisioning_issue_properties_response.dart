// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nsp_access_rule_response.dart';

/// Properties of Provisioning Issue
class const ProvisioningIssuePropertiesResponse({
  /// Description of the issue
  final pulumi.Input<String?>? description,

  /// Type of Issue
  final pulumi.Input<String?>? issueType,

  /// Provisioning state of Network Security Perimeter configuration propagation
  final pulumi.Input<String?>? severity,

  /// Access rules that can be added to the same profile to remediate the issue.
  final pulumi.Input<List<NspAccessRuleResponse>?>? suggestedAccessRules,

  /// ARM IDs of resources that can be associated to the same perimeter to remediate the issue.
  required final pulumi.Input<List<String>> suggestedResourceIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'issueType': ?issueType,
      'severity': ?severity,
      'suggestedAccessRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<NspAccessRuleResponse>,
            List<Map<String, dynamic>>
          >(
            suggestedAccessRules,
            (value) =>
                pulumi.Input.encodeList<
                  NspAccessRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'suggestedResourceIds': suggestedResourceIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      issueType: pulumi.decodeOptionalInput(
        map['issueType'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeOptionalInput(
        map['severity'],
        pulumi.decodeString,
      ),
      suggestedAccessRules: pulumi.decodeOptionalInput(
        map['suggestedAccessRules'],
        (value) =>
            pulumi.decodeObjectList(value, NspAccessRuleResponse.fromMap),
      ),
      suggestedResourceIds: pulumi.decodeInput(
        map['suggestedResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

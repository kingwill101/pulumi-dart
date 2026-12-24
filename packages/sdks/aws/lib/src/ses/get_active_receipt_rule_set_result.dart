// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getActiveReceiptRuleSet.
class const GetActiveReceiptRuleSetResult({
  /// SES receipt rule set ARN.
  final String? arn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// Name of the rule set
  final String? ruleSetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'id': ?id,
      'region': ?region,
      'ruleSetName': ?ruleSetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      ruleSetName: pulumi.decodeOptional(
        map['ruleSetName'],
        pulumi.decodeString,
      ),
    );
  }
}

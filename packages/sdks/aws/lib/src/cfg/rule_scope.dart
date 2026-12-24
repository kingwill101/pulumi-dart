// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleScope({
  /// The IDs of the only AWS resource that you want to trigger an evaluation for the rule. If you specify a resource ID, you must specify one resource type for `complianceResourceTypes`.
  final pulumi.Input<String?>? complianceResourceId,

  /// A list of resource types of only those AWS resources that you want to trigger an evaluation for the ruleE.g., `AWS::EC2::Instance`. You can only specify one type if you also specify a resource ID for `complianceResourceId`. See [relevant part of AWS Docs](http://docs.aws.amazon.com/config/latest/APIReference/API_ResourceIdentifier.html#config-Type-ResourceIdentifier-resourceType) for available types.
  final pulumi.Input<List<String>?>? complianceResourceTypes,

  /// The tag key that is applied to only those AWS resources that you want you want to trigger an evaluation for the rule.
  final pulumi.Input<String?>? tagKey,

  /// The tag value applied to only those AWS resources that you want to trigger an evaluation for the rule.
  final pulumi.Input<String?>? tagValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'complianceResourceId': ?complianceResourceId,
      'complianceResourceTypes': ?complianceResourceTypes,
      'tagKey': ?tagKey,
      'tagValue': ?tagValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      complianceResourceId: pulumi.decodeOptionalInput(
        map['complianceResourceId'],
        pulumi.decodeString,
      ),
      complianceResourceTypes: pulumi.decodeOptionalInput(
        map['complianceResourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagKey: pulumi.decodeOptionalInput(map['tagKey'], pulumi.decodeString),
      tagValue: pulumi.decodeOptionalInput(
        map['tagValue'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_frontdoor_batch_rule_set_rule.dart';

/// Result data returned by getFrontdoorBatchRuleSet.
class const GetFrontdoorBatchRuleSetResult({
  /// The ID of the Front Door Profile associated with this Front Door Batch Rule Set.
  final String? cdnFrontdoorProfileId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The request header name associated with this condition.
  final String? name,
  final String? profileName,
  final String? resourceGroupName,

  /// A `rules` block as defined below.
  final List<GetFrontdoorBatchRuleSetRule>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnFrontdoorProfileId': ?cdnFrontdoorProfileId,
      'id': ?id,
      'name': ?name,
      'profileName': ?profileName,
      'resourceGroupName': ?resourceGroupName,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFrontdoorBatchRuleSetRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnFrontdoorProfileId: pulumi.decodeOptional(
        map['cdnFrontdoorProfileId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      profileName: pulumi.decodeOptional(
        map['profileName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorBatchRuleSetRule.fromMap,
        ),
      ),
    );
  }
}

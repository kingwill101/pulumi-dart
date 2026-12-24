// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_policy_policy_detail_exclusion_rules_amis_last_launched.dart';

class const LifecyclePolicyPolicyDetailExclusionRulesAmis({
  /// Configures whether public AMIs are excluded from the lifecycle action.
  final pulumi.Input<bool?>? isPublic,

  /// Specifies configuration details for Image Builder to exclude the most recent resources from lifecycle actions. Detailed below.
  final pulumi.Input<
    LifecyclePolicyPolicyDetailExclusionRulesAmisLastLaunched?
  >?
  lastLaunched,

  /// Configures AWS Regions that are excluded from the lifecycle action.
  final pulumi.Input<List<String>?>? regions,

  /// Specifies AWS accounts whose resources are excluded from the lifecycle action.
  final pulumi.Input<List<String>?>? sharedAccounts,

  /// Lists tags that should be excluded from lifecycle actions for the AMIs that have them.
  final pulumi.Input<Map<String, String>?>? tagMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isPublic': ?isPublic,
      'lastLaunched':
          ?pulumi.Input.mapOptionalInputValue<
            LifecyclePolicyPolicyDetailExclusionRulesAmisLastLaunched,
            Map<String, dynamic>
          >(lastLaunched, (value) => value.toMap()),
      'regions': ?regions,
      'sharedAccounts': ?sharedAccounts,
      'tagMap': ?tagMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isPublic: pulumi.decodeOptionalInput(map['isPublic'], pulumi.decodeBool),
      lastLaunched: pulumi.decodeOptionalObjectInput(
        map['lastLaunched'],
        LifecyclePolicyPolicyDetailExclusionRulesAmisLastLaunched.fromMap,
      ),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sharedAccounts: pulumi.decodeOptionalInput(
        map['sharedAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagMap: pulumi.decodeOptionalInput(
        map['tagMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

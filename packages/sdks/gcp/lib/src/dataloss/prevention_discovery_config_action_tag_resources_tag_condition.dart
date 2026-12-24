// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_action_tag_resources_tag_condition_sensitivity_score.dart';
import 'prevention_discovery_config_action_tag_resources_tag_condition_tag.dart';

class const PreventionDiscoveryConfigActionTagResourcesTagCondition({
  /// Conditions attaching the tag to a resource on its profile having this sensitivity score.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDiscoveryConfigActionTagResourcesTagConditionSensitivityScore?
  >?
  sensitivityScore,

  /// The tag value to attach to resources.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDiscoveryConfigActionTagResourcesTagConditionTag?
  >?
  tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sensitivityScore':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigActionTagResourcesTagConditionSensitivityScore,
            Map<String, dynamic>
          >(sensitivityScore, (value) => value.toMap()),
      'tag':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigActionTagResourcesTagConditionTag,
            Map<String, dynamic>
          >(tag, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sensitivityScore: pulumi.decodeOptionalObjectInput(
        map['sensitivityScore'],
        PreventionDiscoveryConfigActionTagResourcesTagConditionSensitivityScore
            .fromMap,
      ),
      tag: pulumi.decodeOptionalObjectInput(
        map['tag'],
        PreventionDiscoveryConfigActionTagResourcesTagConditionTag.fromMap,
      ),
    );
  }
}

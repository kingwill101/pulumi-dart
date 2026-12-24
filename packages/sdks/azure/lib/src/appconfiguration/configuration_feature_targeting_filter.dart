// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_feature_targeting_filter_group.dart';

class const ConfigurationFeatureTargetingFilter({
  /// A number representing the percentage of the entire user base.
  required final pulumi.Input<int> defaultRolloutPercentage,

  /// One or more `groups` blocks as defined below.
  final pulumi.Input<List<ConfigurationFeatureTargetingFilterGroup>?>? groups,

  /// A list of users to target for this feature.
  final pulumi.Input<List<String>?>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultRolloutPercentage': defaultRolloutPercentage,
      'groups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationFeatureTargetingFilterGroup>,
            List<Map<String, dynamic>>
          >(
            groups,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationFeatureTargetingFilterGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'users': ?users,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultRolloutPercentage: pulumi.decodeInput(
        map['defaultRolloutPercentage'],
        pulumi.decodeInt,
      ),
      groups: pulumi.decodeOptionalInput(
        map['groups'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationFeatureTargetingFilterGroup.fromMap,
        ),
      ),
      users: pulumi.decodeOptionalInput(
        map['users'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

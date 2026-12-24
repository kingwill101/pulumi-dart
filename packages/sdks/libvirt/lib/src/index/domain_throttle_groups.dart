// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_throttle_groups_throttle_group.dart';

class const DomainThrottleGroups({
  /// Sets individual throttle group configurations.
  final pulumi.Input<List<DomainThrottleGroupsThrottleGroup>?>? throttleGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'throttleGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainThrottleGroupsThrottleGroup>,
            List<Map<String, dynamic>>
          >(
            throttleGroups,
            (value) =>
                pulumi.Input.encodeList<
                  DomainThrottleGroupsThrottleGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      throttleGroups: pulumi.decodeOptionalInput(
        map['throttleGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainThrottleGroupsThrottleGroup.fromMap,
        ),
      ),
    );
  }
}

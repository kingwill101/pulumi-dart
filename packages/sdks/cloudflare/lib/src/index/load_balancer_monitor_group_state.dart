// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_monitor_group_member.dart';

/// Input properties used for looking up and filtering LoadBalancerMonitorGroup resources.
class const LoadBalancerMonitorGroupState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// The timestamp of when the monitor group was created
  final pulumi.Input<String?>? createdOn,

  /// A short description of the monitor group
  final pulumi.Input<String?>? description,

  /// List of monitors in this group
  final pulumi.Input<List<LoadBalancerMonitorGroupMember>?>? members,

  /// The timestamp of when the monitor group was last updated
  final pulumi.Input<String?>? modifiedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdOn': ?createdOn,
      'description': ?description,
      'members':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerMonitorGroupMember>,
            List<Map<String, dynamic>>
          >(
            members,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerMonitorGroupMember,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'modifiedOn': ?modifiedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      members: pulumi.decodeOptionalInput(
        map['members'],
        (value) => pulumi.decodeObjectList(
          value,
          LoadBalancerMonitorGroupMember.fromMap,
        ),
      ),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
    );
  }
}

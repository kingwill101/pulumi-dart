// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The current status of a dynamic group along with timestamp.
class const DynamicGroupStatusResponseCloudidentityV1beta1({
  /// Status of the dynamic group.
  required final pulumi.Input<String> status,

  /// The latest time at which the dynamic group is guaranteed to be in the given status. If status is `UP_TO_DATE`, the latest time at which the dynamic group was confirmed to be up-to-date. If status is `UPDATING_MEMBERSHIPS`, the time at which dynamic group was created.
  required final pulumi.Input<String> statusTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': status, 'statusTime': statusTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusTime: pulumi.decodeInput(map['statusTime'], pulumi.decodeString),
    );
  }
}

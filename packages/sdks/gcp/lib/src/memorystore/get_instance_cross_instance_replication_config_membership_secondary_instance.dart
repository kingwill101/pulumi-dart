// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceCrossInstanceReplicationConfigMembershipSecondaryInstance({
  /// The full resource path of the secondary instance in the format: projects/{project}/locations/{region}/instance/{instance-id}
  required final pulumi.Input<String> instance,

  /// The unique id of the secondary instance.
  required final pulumi.Input<String> uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instance': instance, 'uid': uid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
    );
  }
}

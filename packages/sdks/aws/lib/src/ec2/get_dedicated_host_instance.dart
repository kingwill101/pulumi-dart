// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDedicatedHostInstance({
  /// The ID of the instance running on the Dedicated Host.
  required final pulumi.Input<String> instanceId,

  /// The instance type of the running instance.
  required final pulumi.Input<String> instanceType,

  /// The ID of the AWS account that owns the instance.
  required final pulumi.Input<String> ownerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceId': instanceId,
      'instanceType': instanceType,
      'ownerId': ownerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeInput(map['ownerId'], pulumi.decodeString),
    );
  }
}

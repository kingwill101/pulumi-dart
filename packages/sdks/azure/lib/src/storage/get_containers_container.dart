// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetContainersContainer({
  /// The data plane ID of the Storage Container.
  required final pulumi.Input<String> dataPlaneId,

  /// The name of this Storage Container.
  required final pulumi.Input<String> name,

  /// The resource manager ID of the Storage Container.
  required final pulumi.Input<String> resourceManagerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPlaneId': dataPlaneId,
      'name': name,
      'resourceManagerId': resourceManagerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPlaneId: pulumi.decodeInput(map['dataPlaneId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceManagerId: pulumi.decodeInput(
        map['resourceManagerId'],
        pulumi.decodeString,
      ),
    );
  }
}

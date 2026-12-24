// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_view_status_response.dart';

class const SubResourceWithColocationStatusResponse({
  /// Describes colocation status of a resource in the Proximity Placement Group.
  final pulumi.Input<InstanceViewStatusResponse?>? colocationStatus,

  /// Resource Id
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'colocationStatus':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceViewStatusResponse,
            Map<String, dynamic>
          >(colocationStatus, (value) => value.toMap()),
      'id': ?id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      colocationStatus: pulumi.decodeOptionalObjectInput(
        map['colocationStatus'],
        InstanceViewStatusResponse.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
    );
  }
}

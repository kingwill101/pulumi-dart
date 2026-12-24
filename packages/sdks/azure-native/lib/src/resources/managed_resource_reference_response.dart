// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The managed resource model.
class ManagedResourceReferenceResponse {
  /// denyAssignment settings applied to the resource.
  final pulumi.Input<String?>? denyStatus;

  /// The ARM Resource ID of a resource managed by the deployment stack.
  final pulumi.Input<String> id;

  /// Current management state of the resource in the deployment stack.
  final pulumi.Input<String?>? status;

  /// Creates a new [ManagedResourceReferenceResponse].
  /// [denyStatus] denyAssignment settings applied to the resource.
  /// [id] The ARM Resource ID of a resource managed by the deployment stack.
  /// [status] Current management state of the resource in the deployment stack.
  new({pulumi.Input<String?>? denyStatus, required this.id, this.status})
    : denyStatus = denyStatus ?? pulumi.Input.fromValue('none');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'denyStatus': ?denyStatus,
      'id': id,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      denyStatus: pulumi.decodeOptionalInput(
        map['denyStatus'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}

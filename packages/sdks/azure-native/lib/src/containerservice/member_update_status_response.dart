// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'update_status_response.dart';

/// The status of a member update operation.
class const MemberUpdateStatusResponse({
  /// The Azure resource id of the target Kubernetes cluster.
  required final pulumi.Input<String> clusterResourceId,

  /// The status message after processing the member update operation.
  required final pulumi.Input<String> message,

  /// The name of the FleetMember.
  required final pulumi.Input<String> name,

  /// The operation resource id of the latest attempt to perform the operation.
  required final pulumi.Input<String> operationId,

  /// The status of the MemberUpdate operation.
  required final pulumi.Input<UpdateStatusResponse> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterResourceId': clusterResourceId,
      'message': message,
      'name': name,
      'operationId': operationId,
      'status':
          pulumi.Input.mapInputValue<
            UpdateStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterResourceId: pulumi.decodeInput(
        map['clusterResourceId'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      operationId: pulumi.decodeInput(map['operationId'], pulumi.decodeString),
      status: pulumi.decodeObjectInput(
        map['status'],
        UpdateStatusResponse.fromMap,
      ),
    );
  }
}

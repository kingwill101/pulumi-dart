// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// This is used to represent the various nodes of the distributed container.
class const DistributedNodesInfoResponse({
  /// Error Details if the Status is non-success.
  final pulumi.Input<ErrorDetailResponse?>? errorDetail,

  /// Name of the node under a distributed container.
  final pulumi.Input<String?>? nodeName,

  /// ARM resource id of the node
  final pulumi.Input<String?>? sourceResourceId,

  /// Status of this Node.
  /// Failed | Succeeded
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorDetail':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorDetailResponse,
            Map<String, dynamic>
          >(errorDetail, (value) => value.toMap()),
      'nodeName': ?nodeName,
      'sourceResourceId': ?sourceResourceId,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorDetail: pulumi.decodeOptionalObjectInput(
        map['errorDetail'],
        ErrorDetailResponse.fromMap,
      ),
      nodeName: pulumi.decodeOptionalInput(
        map['nodeName'],
        pulumi.decodeString,
      ),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_info_response.dart';

/// The connection information through which to interact with a blockchain node.
class const ConnectionInfoResponse({
  /// The endpoint information through which to interact with a blockchain node.
  required final pulumi.Input<EndpointInfoResponse> endpointInfo,

  /// A service attachment that exposes a node, and has the following format: projects/{project}/regions/{region}/serviceAttachments/{service_attachment_name}
  required final pulumi.Input<String> serviceAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointInfo':
          pulumi.Input.mapInputValue<
            EndpointInfoResponse,
            Map<String, dynamic>
          >(endpointInfo, (value) => value.toMap()),
      'serviceAttachment': serviceAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointInfo: pulumi.decodeObjectInput(
        map['endpointInfo'],
        EndpointInfoResponse.fromMap,
      ),
      serviceAttachment: pulumi.decodeInput(
        map['serviceAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}

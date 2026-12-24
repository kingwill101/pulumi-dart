// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_rpc_error_info_response.dart';
import 'google_rpc_status_response.dart';

/// PSC connection details on consumer side.
class const ConsumerPscConnectionResponse({
  /// The most recent error during operating this connection.
  required final pulumi.Input<GoogleRpcStatusResponse> error,

  /// The error info for the latest error during operating this connection.
  required final pulumi.Input<GoogleRpcErrorInfoResponse> errorInfo,

  /// The error type indicates whether the error is consumer facing, producer facing or system internal.
  required final pulumi.Input<String> errorType,

  /// The URI of the consumer forwarding rule created. Example: projects/{projectNumOrId}/regions/us-east1/networks/{resourceId}.
  required final pulumi.Input<String> forwardingRule,

  /// The last Compute Engine operation to setup PSC connection.
  required final pulumi.Input<String> gceOperation,

  /// The IP literal allocated on the consumer network for the PSC forwarding rule that is created to connect to the producer service attachment in this service connection map.
  required final pulumi.Input<String> ip,

  /// The consumer network whose PSC forwarding rule is connected to the service attachments in this service connection map. Note that the network could be on a different project (shared VPC).
  required final pulumi.Input<String> network,

  /// The consumer project whose PSC forwarding rule is connected to the service attachments in this service connection map.
  required final pulumi.Input<String> project,

  /// The PSC connection id of the PSC forwarding rule connected to the service attachments in this service connection map.
  required final pulumi.Input<String> pscConnectionId,

  /// The URI of a service attachment which is the target of the PSC connection.
  required final pulumi.Input<String> serviceAttachmentUri,

  /// The state of the PSC connection.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          pulumi.Input.mapInputValue<
            GoogleRpcStatusResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'errorInfo':
          pulumi.Input.mapInputValue<
            GoogleRpcErrorInfoResponse,
            Map<String, dynamic>
          >(errorInfo, (value) => value.toMap()),
      'errorType': errorType,
      'forwardingRule': forwardingRule,
      'gceOperation': gceOperation,
      'ip': ip,
      'network': network,
      'project': project,
      'pscConnectionId': pscConnectionId,
      'serviceAttachmentUri': serviceAttachmentUri,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(
        map['error'],
        GoogleRpcStatusResponse.fromMap,
      ),
      errorInfo: pulumi.decodeObjectInput(
        map['errorInfo'],
        GoogleRpcErrorInfoResponse.fromMap,
      ),
      errorType: pulumi.decodeInput(map['errorType'], pulumi.decodeString),
      forwardingRule: pulumi.decodeInput(
        map['forwardingRule'],
        pulumi.decodeString,
      ),
      gceOperation: pulumi.decodeInput(
        map['gceOperation'],
        pulumi.decodeString,
      ),
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      pscConnectionId: pulumi.decodeInput(
        map['pscConnectionId'],
        pulumi.decodeString,
      ),
      serviceAttachmentUri: pulumi.decodeInput(
        map['serviceAttachmentUri'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}

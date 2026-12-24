// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_rpc_error_info_response.dart';
import 'google_rpc_status_response.dart';

/// Information about a specific Private Service Connect connection.
class const PscConnectionResponse({
  /// The resource reference of the consumer address.
  required final pulumi.Input<String> consumerAddress,

  /// The resource reference of the PSC Forwarding Rule within the consumer VPC.
  required final pulumi.Input<String> consumerForwardingRule,

  /// The project where the PSC connection is created.
  required final pulumi.Input<String> consumerTargetProject,

  /// The most recent error during operating this connection.
  required final pulumi.Input<GoogleRpcStatusResponse> error,

  /// The error info for the latest error during operating this connection.
  required final pulumi.Input<GoogleRpcErrorInfoResponse> errorInfo,

  /// The error type indicates whether the error is consumer facing, producer facing or system internal.
  required final pulumi.Input<String> errorType,

  /// The last Compute Engine operation to setup PSC connection.
  required final pulumi.Input<String> gceOperation,

  /// The PSC connection id of the PSC forwarding rule.
  required final pulumi.Input<String> pscConnectionId,

  /// State of the PSC Connection
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerAddress': consumerAddress,
      'consumerForwardingRule': consumerForwardingRule,
      'consumerTargetProject': consumerTargetProject,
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
      'gceOperation': gceOperation,
      'pscConnectionId': pscConnectionId,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerAddress: pulumi.decodeInput(
        map['consumerAddress'],
        pulumi.decodeString,
      ),
      consumerForwardingRule: pulumi.decodeInput(
        map['consumerForwardingRule'],
        pulumi.decodeString,
      ),
      consumerTargetProject: pulumi.decodeInput(
        map['consumerTargetProject'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeObjectInput(
        map['error'],
        GoogleRpcStatusResponse.fromMap,
      ),
      errorInfo: pulumi.decodeObjectInput(
        map['errorInfo'],
        GoogleRpcErrorInfoResponse.fromMap,
      ),
      errorType: pulumi.decodeInput(map['errorType'], pulumi.decodeString),
      gceOperation: pulumi.decodeInput(
        map['gceOperation'],
        pulumi.decodeString,
      ),
      pscConnectionId: pulumi.decodeInput(
        map['pscConnectionId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}

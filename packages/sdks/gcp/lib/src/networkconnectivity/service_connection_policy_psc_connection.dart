// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_connection_policy_psc_connection_error.dart';
import 'service_connection_policy_psc_connection_error_info.dart';

class const ServiceConnectionPolicyPscConnection({
  /// The resource reference of the consumer address.
  final pulumi.Input<String?>? consumerAddress,

  /// The resource reference of the PSC Forwarding Rule within the consumer VPC.
  final pulumi.Input<String?>? consumerForwardingRule,

  /// The project where the PSC connection is created.
  final pulumi.Input<String?>? consumerTargetProject,

  /// The most recent error during operating this connection.
  /// Structure is documented below.
  final pulumi.Input<ServiceConnectionPolicyPscConnectionError?>? error,

  /// The error info for the latest error during operating this connection.
  /// Structure is documented below.
  final pulumi.Input<ServiceConnectionPolicyPscConnectionErrorInfo?>? errorInfo,

  /// The error type indicates whether the error is consumer facing, producer
  /// facing or system internal.
  /// Possible values are: `CONNECTION_ERROR_TYPE_UNSPECIFIED`, `ERROR_INTERNAL`, `ERROR_CONSUMER_SIDE`, `ERROR_PRODUCER_SIDE`.
  final pulumi.Input<String?>? errorType,

  /// The last Compute Engine operation to setup PSC connection.
  final pulumi.Input<String?>? gceOperation,

  /// The PSC connection id of the PSC forwarding rule.
  final pulumi.Input<String?>? pscConnectionId,

  /// The state of the PSC connection.
  /// Possible values are: `STATE_UNSPECIFIED`, `ACTIVE`, `CREATING`, `DELETING`, `FAILED`.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerAddress': ?consumerAddress,
      'consumerForwardingRule': ?consumerForwardingRule,
      'consumerTargetProject': ?consumerTargetProject,
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceConnectionPolicyPscConnectionError,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'errorInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceConnectionPolicyPscConnectionErrorInfo,
            Map<String, dynamic>
          >(errorInfo, (value) => value.toMap()),
      'errorType': ?errorType,
      'gceOperation': ?gceOperation,
      'pscConnectionId': ?pscConnectionId,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerAddress: pulumi.decodeOptionalInput(
        map['consumerAddress'],
        pulumi.decodeString,
      ),
      consumerForwardingRule: pulumi.decodeOptionalInput(
        map['consumerForwardingRule'],
        pulumi.decodeString,
      ),
      consumerTargetProject: pulumi.decodeOptionalInput(
        map['consumerTargetProject'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        ServiceConnectionPolicyPscConnectionError.fromMap,
      ),
      errorInfo: pulumi.decodeOptionalObjectInput(
        map['errorInfo'],
        ServiceConnectionPolicyPscConnectionErrorInfo.fromMap,
      ),
      errorType: pulumi.decodeOptionalInput(
        map['errorType'],
        pulumi.decodeString,
      ),
      gceOperation: pulumi.decodeOptionalInput(
        map['gceOperation'],
        pulumi.decodeString,
      ),
      pscConnectionId: pulumi.decodeOptionalInput(
        map['pscConnectionId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}

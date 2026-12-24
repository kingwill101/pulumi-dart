// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'failed_data_response.dart';

/// QueuedResourceState defines the details of the QueuedResource request.
class const QueuedResourceStateResponse({
  /// Further data for the accepted state.
  required final pulumi.Input<Map<String, dynamic>> acceptedData,

  /// Further data for the active state.
  required final pulumi.Input<Map<String, dynamic>> activeData,

  /// Further data for the creating state.
  required final pulumi.Input<Map<String, dynamic>> creatingData,

  /// Further data for the deleting state.
  required final pulumi.Input<Map<String, dynamic>> deletingData,

  /// Further data for the failed state.
  required final pulumi.Input<FailedDataResponse> failedData,

  /// Further data for the provisioning state.
  required final pulumi.Input<Map<String, dynamic>> provisioningData,

  /// State of the QueuedResource request.
  required final pulumi.Input<String> state,

  /// The initiator of the QueuedResources's current state.
  required final pulumi.Input<String> stateInitiator,

  /// Further data for the suspended state.
  required final pulumi.Input<Map<String, dynamic>> suspendedData,

  /// Further data for the suspending state.
  required final pulumi.Input<Map<String, dynamic>> suspendingData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptedData': acceptedData,
      'activeData': activeData,
      'creatingData': creatingData,
      'deletingData': deletingData,
      'failedData':
          pulumi.Input.mapInputValue<FailedDataResponse, Map<String, dynamic>>(
            failedData,
            (value) => value.toMap(),
          ),
      'provisioningData': provisioningData,
      'state': state,
      'stateInitiator': stateInitiator,
      'suspendedData': suspendedData,
      'suspendingData': suspendingData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptedData: pulumi.decodeInput(
        map['acceptedData'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      activeData: pulumi.decodeInput(
        map['activeData'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      creatingData: pulumi.decodeInput(
        map['creatingData'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      deletingData: pulumi.decodeInput(
        map['deletingData'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      failedData: pulumi.decodeObjectInput(
        map['failedData'],
        FailedDataResponse.fromMap,
      ),
      provisioningData: pulumi.decodeInput(
        map['provisioningData'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      stateInitiator: pulumi.decodeInput(
        map['stateInitiator'],
        pulumi.decodeString,
      ),
      suspendedData: pulumi.decodeInput(
        map['suspendedData'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      suspendingData: pulumi.decodeInput(
        map['suspendingData'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}

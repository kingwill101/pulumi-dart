// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_error_response.dart';

/// Describes the properties of an virtual machine instance view for available patch summary.
class const AvailablePatchSummaryResponse({
  /// The activity ID of the operation that produced this result. It is used to correlate across CRP and extension logs.
  required final pulumi.Input<String> assessmentActivityId,

  /// The number of critical or security patches that have been detected as available and not yet installed.
  required final pulumi.Input<int> criticalAndSecurityPatchCount,

  /// The errors that were encountered during execution of the operation. The details array contains the list of them.
  required final pulumi.Input<ApiErrorResponse> error,

  /// The UTC timestamp when the operation began.
  required final pulumi.Input<String> lastModifiedTime,

  /// The number of all available patches excluding critical and security.
  required final pulumi.Input<int> otherPatchCount,

  /// The overall reboot status of the VM. It will be true when partially installed patches require a reboot to complete installation but the reboot has not yet occurred.
  required final pulumi.Input<bool> rebootPending,

  /// The UTC timestamp when the operation began.
  required final pulumi.Input<String> startTime,

  /// The overall success or failure status of the operation. It remains "InProgress" until the operation completes. At that point it will become "Unknown", "Failed", "Succeeded", or "CompletedWithWarnings."
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentActivityId': assessmentActivityId,
      'criticalAndSecurityPatchCount': criticalAndSecurityPatchCount,
      'error':
          pulumi.Input.mapInputValue<ApiErrorResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'lastModifiedTime': lastModifiedTime,
      'otherPatchCount': otherPatchCount,
      'rebootPending': rebootPending,
      'startTime': startTime,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentActivityId: pulumi.decodeInput(
        map['assessmentActivityId'],
        pulumi.decodeString,
      ),
      criticalAndSecurityPatchCount: pulumi.decodeInput(
        map['criticalAndSecurityPatchCount'],
        pulumi.decodeInt,
      ),
      error: pulumi.decodeObjectInput(map['error'], ApiErrorResponse.fromMap),
      lastModifiedTime: pulumi.decodeInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      otherPatchCount: pulumi.decodeInput(
        map['otherPatchCount'],
        pulumi.decodeInt,
      ),
      rebootPending: pulumi.decodeInput(
        map['rebootPending'],
        pulumi.decodeBool,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}

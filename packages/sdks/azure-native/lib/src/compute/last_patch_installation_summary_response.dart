// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_error_response.dart';

/// Describes the properties of the last installed patch summary.
class const LastPatchInstallationSummaryResponse({
  /// The errors that were encountered during execution of the operation. The details array contains the list of them.
  required final pulumi.Input<ApiErrorResponse> error,

  /// The number of all available patches but excluded explicitly by a customer-specified exclusion list match.
  required final pulumi.Input<int> excludedPatchCount,

  /// The count of patches that failed installation.
  required final pulumi.Input<int> failedPatchCount,

  /// The activity ID of the operation that produced this result. It is used to correlate across CRP and extension logs.
  required final pulumi.Input<String> installationActivityId,

  /// The count of patches that successfully installed.
  required final pulumi.Input<int> installedPatchCount,

  /// The UTC timestamp when the operation began.
  required final pulumi.Input<String> lastModifiedTime,

  /// Describes whether the operation ran out of time before it completed all its intended actions
  required final pulumi.Input<bool> maintenanceWindowExceeded,

  /// The number of all available patches but not going to be installed because it didn't match a classification or inclusion list entry.
  required final pulumi.Input<int> notSelectedPatchCount,

  /// The number of all available patches expected to be installed over the course of the patch installation operation.
  required final pulumi.Input<int> pendingPatchCount,

  /// The UTC timestamp when the operation began.
  required final pulumi.Input<String> startTime,

  /// The overall success or failure status of the operation. It remains "InProgress" until the operation completes. At that point it will become "Unknown", "Failed", "Succeeded", or "CompletedWithWarnings."
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          pulumi.Input.mapInputValue<ApiErrorResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'excludedPatchCount': excludedPatchCount,
      'failedPatchCount': failedPatchCount,
      'installationActivityId': installationActivityId,
      'installedPatchCount': installedPatchCount,
      'lastModifiedTime': lastModifiedTime,
      'maintenanceWindowExceeded': maintenanceWindowExceeded,
      'notSelectedPatchCount': notSelectedPatchCount,
      'pendingPatchCount': pendingPatchCount,
      'startTime': startTime,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(map['error'], ApiErrorResponse.fromMap),
      excludedPatchCount: pulumi.decodeInput(
        map['excludedPatchCount'],
        pulumi.decodeInt,
      ),
      failedPatchCount: pulumi.decodeInput(
        map['failedPatchCount'],
        pulumi.decodeInt,
      ),
      installationActivityId: pulumi.decodeInput(
        map['installationActivityId'],
        pulumi.decodeString,
      ),
      installedPatchCount: pulumi.decodeInput(
        map['installedPatchCount'],
        pulumi.decodeInt,
      ),
      lastModifiedTime: pulumi.decodeInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      maintenanceWindowExceeded: pulumi.decodeInput(
        map['maintenanceWindowExceeded'],
        pulumi.decodeBool,
      ),
      notSelectedPatchCount: pulumi.decodeInput(
        map['notSelectedPatchCount'],
        pulumi.decodeInt,
      ),
      pendingPatchCount: pulumi.decodeInput(
        map['pendingPatchCount'],
        pulumi.decodeInt,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}

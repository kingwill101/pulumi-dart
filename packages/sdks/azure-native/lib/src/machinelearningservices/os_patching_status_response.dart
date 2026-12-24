// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_response_response.dart';

/// Returns metadata about the os patching.
class const OsPatchingStatusResponse({
  /// Time of the latest os patching.
  final pulumi.Input<String?>? latestPatchTime,

  /// Collection of errors encountered when doing os patching.
  final pulumi.Input<List<ErrorResponseResponse>?>? osPatchingErrors,

  /// The os patching status.
  final pulumi.Input<String?>? patchStatus,

  /// Specifies whether this compute instance is pending for reboot to finish os patching.
  final pulumi.Input<bool?>? rebootPending,

  /// Time of scheduled reboot.
  final pulumi.Input<String?>? scheduledRebootTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'latestPatchTime': ?latestPatchTime,
      'osPatchingErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ErrorResponseResponse>,
            List<Map<String, dynamic>>
          >(
            osPatchingErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ErrorResponseResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'patchStatus': ?patchStatus,
      'rebootPending': ?rebootPending,
      'scheduledRebootTime': ?scheduledRebootTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latestPatchTime: pulumi.decodeOptionalInput(
        map['latestPatchTime'],
        pulumi.decodeString,
      ),
      osPatchingErrors: pulumi.decodeOptionalInput(
        map['osPatchingErrors'],
        (value) =>
            pulumi.decodeObjectList(value, ErrorResponseResponse.fromMap),
      ),
      patchStatus: pulumi.decodeOptionalInput(
        map['patchStatus'],
        pulumi.decodeString,
      ),
      rebootPending: pulumi.decodeOptionalInput(
        map['rebootPending'],
        pulumi.decodeBool,
      ),
      scheduledRebootTime: pulumi.decodeOptionalInput(
        map['scheduledRebootTime'],
        pulumi.decodeString,
      ),
    );
  }
}

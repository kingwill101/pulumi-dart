// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_restore_range_response.dart';

/// Blob restore parameters
class const BlobRestoreParametersResponse({
  /// Blob ranges to restore.
  required final pulumi.Input<List<BlobRestoreRangeResponse>> blobRanges,

  /// Restore blob to the specified time.
  required final pulumi.Input<String> timeToRestore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobRanges':
          pulumi.Input.mapInputValue<
            List<BlobRestoreRangeResponse>,
            List<Map<String, dynamic>>
          >(
            blobRanges,
            (value) =>
                pulumi.Input.encodeList<
                  BlobRestoreRangeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeToRestore': timeToRestore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobRanges: pulumi.decodeInput(
        map['blobRanges'],
        (value) =>
            pulumi.decodeObjectList(value, BlobRestoreRangeResponse.fromMap),
      ),
      timeToRestore: pulumi.decodeInput(
        map['timeToRestore'],
        pulumi.decodeString,
      ),
    );
  }
}

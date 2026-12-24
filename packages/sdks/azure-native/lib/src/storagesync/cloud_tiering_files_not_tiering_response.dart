// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'files_not_tiering_error_response.dart';

/// Server endpoint cloud tiering status object.
class const CloudTieringFilesNotTieringResponse({
  /// Array of tiering errors
  required final pulumi.Input<List<FilesNotTieringErrorResponse>> errors,

  /// Last updated timestamp
  required final pulumi.Input<String> lastUpdatedTimestamp,

  /// Last cloud tiering result (HResult)
  required final pulumi.Input<double> totalFileCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors':
          pulumi.Input.mapInputValue<
            List<FilesNotTieringErrorResponse>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  FilesNotTieringErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastUpdatedTimestamp': lastUpdatedTimestamp,
      'totalFileCount': totalFileCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          FilesNotTieringErrorResponse.fromMap,
        ),
      ),
      lastUpdatedTimestamp: pulumi.decodeInput(
        map['lastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
      totalFileCount: pulumi.decodeInput(
        map['totalFileCount'],
        pulumi.decodeNumber,
      ),
    );
  }
}

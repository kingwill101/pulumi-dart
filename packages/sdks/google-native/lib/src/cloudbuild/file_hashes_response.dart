// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hash_response.dart';

/// Container message for hashes of byte content of files, used in SourceProvenance messages to verify integrity of source input to the build.
class const FileHashesResponse({
  /// Collection of file hashes.
  required final pulumi.Input<List<HashResponse>> fileHash,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileHash':
          pulumi.Input.mapInputValue<
            List<HashResponse>,
            List<Map<String, dynamic>>
          >(
            fileHash,
            (value) =>
                pulumi.Input.encodeList<HashResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileHash: pulumi.decodeInput(
        map['fileHash'],
        (value) => pulumi.decodeObjectList(value, HashResponse.fromMap),
      ),
    );
  }
}

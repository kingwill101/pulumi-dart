// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_share_response.dart';

/// Storage profile for storage related settings of a container group profile.
class const StorageProfileResponse({
  final pulumi.Input<List<FileShareResponse>?>? fileShares,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileShares':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileShareResponse>,
            List<Map<String, dynamic>>
          >(
            fileShares,
            (value) =>
                pulumi.Input.encodeList<
                  FileShareResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileShares: pulumi.decodeOptionalInput(
        map['fileShares'],
        (value) => pulumi.decodeObjectList(value, FileShareResponse.fromMap),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_share.dart';

/// Storage profile for storage related settings of a container group profile.
class const StorageProfile({final pulumi.Input<List<FileShare>?>? fileShares}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileShares':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileShare>,
            List<Map<String, dynamic>>
          >(
            fileShares,
            (value) => pulumi.Input.encodeList<FileShare, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileShares: pulumi.decodeOptionalInput(
        map['fileShares'],
        (value) => pulumi.decodeObjectList(value, FileShare.fromMap),
      ),
    );
  }
}

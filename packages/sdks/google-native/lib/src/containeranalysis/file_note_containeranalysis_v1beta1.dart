// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_note_file_type_containeranalysis_v1beta1.dart';

/// FileNote represents an SPDX File Information section: https://spdx.github.io/spdx-spec/4-file-information/
class const FileNoteContaineranalysisV1beta1({
  /// Provide a unique identifier to match analysis information on each specific file in a package
  final pulumi.Input<List<String>?>? checksum,

  /// This field provides information about the type of file identified
  final pulumi.Input<FileNoteFileTypeContaineranalysisV1beta1?>? fileType,

  /// Identify the full path and filename that corresponds to the file information in this section
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checksum': ?checksum,
      'fileType':
          ?pulumi.Input.mapOptionalInputValue<
            FileNoteFileTypeContaineranalysisV1beta1,
            String
          >(fileType, (value) => value.wireValue),
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checksum: pulumi.decodeOptionalInput(
        map['checksum'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fileType: pulumi.decodeEnumOptionalInput(
        map['fileType'],
        FileNoteFileTypeContaineranalysisV1beta1.fromValue,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}

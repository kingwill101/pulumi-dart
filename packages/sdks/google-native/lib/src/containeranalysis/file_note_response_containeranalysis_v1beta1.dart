// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// FileNote represents an SPDX File Information section: https://spdx.github.io/spdx-spec/4-file-information/
class const FileNoteResponseContaineranalysisV1beta1({
  /// Provide a unique identifier to match analysis information on each specific file in a package
  required final pulumi.Input<List<String>> checksum,

  /// This field provides information about the type of file identified
  required final pulumi.Input<String> fileType,

  /// Identify the full path and filename that corresponds to the file information in this section
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checksum': checksum,
      'fileType': fileType,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checksum: pulumi.decodeInput(
        map['checksum'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fileType: pulumi.decodeInput(map['fileType'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}

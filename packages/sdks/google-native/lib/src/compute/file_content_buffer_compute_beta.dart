// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_content_buffer_file_type_compute_beta.dart';

class const FileContentBufferComputeBeta({
  /// The raw content in the secure keys file.
  final pulumi.Input<String?>? content,

  /// The file type of source file.
  final pulumi.Input<FileContentBufferFileTypeComputeBeta?>? fileType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'fileType':
          ?pulumi.Input.mapOptionalInputValue<
            FileContentBufferFileTypeComputeBeta,
            String
          >(fileType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      fileType: pulumi.decodeEnumOptionalInput(
        map['fileType'],
        FileContentBufferFileTypeComputeBeta.fromValue,
      ),
    );
  }
}

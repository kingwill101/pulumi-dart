// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Avro write settings.
class const AvroWriteSettingsResponse({
  /// Specifies the file name pattern &lt;fileNamePrefix&gt;_&lt;fileIndex&gt;.&lt;fileExtension&gt; when copy from non-file based store without partitionOptions. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? fileNamePrefix,

  /// Limit the written file's row count to be smaller than or equal to the specified count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxRowsPerFile,

  /// Top level record name in write result, which is required in AVRO spec.
  final pulumi.Input<String?>? recordName,

  /// Record namespace in the write result.
  final pulumi.Input<String?>? recordNamespace,

  /// The write setting type.
  /// Expected value is 'AvroWriteSettings'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileNamePrefix': ?fileNamePrefix,
      'maxRowsPerFile': ?maxRowsPerFile,
      'recordName': ?recordName,
      'recordNamespace': ?recordNamespace,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileNamePrefix: pulumi.decodeOptionalInput(
        map['fileNamePrefix'],
        (value) => value,
      ),
      maxRowsPerFile: pulumi.decodeOptionalInput(
        map['maxRowsPerFile'],
        (value) => value,
      ),
      recordName: pulumi.decodeOptionalInput(
        map['recordName'],
        pulumi.decodeString,
      ),
      recordNamespace: pulumi.decodeOptionalInput(
        map['recordNamespace'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

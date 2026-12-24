// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Delimited text write settings.
class const DelimitedTextWriteSettingsResponse({
  /// The file extension used to create the files. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> fileExtension,

  /// Specifies the file name pattern &lt;fileNamePrefix&gt;_&lt;fileIndex&gt;.&lt;fileExtension&gt; when copy from non-file based store without partitionOptions. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? fileNamePrefix,

  /// Limit the written file's row count to be smaller than or equal to the specified count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxRowsPerFile,

  /// Indicates whether string values should always be enclosed with quotes. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? quoteAllText,

  /// The write setting type.
  /// Expected value is 'DelimitedTextWriteSettings'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileExtension': fileExtension,
      'fileNamePrefix': ?fileNamePrefix,
      'maxRowsPerFile': ?maxRowsPerFile,
      'quoteAllText': ?quoteAllText,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileExtension: pulumi.decodeInput(map['fileExtension'], (value) => value),
      fileNamePrefix: pulumi.decodeOptionalInput(
        map['fileNamePrefix'],
        (value) => value,
      ),
      maxRowsPerFile: pulumi.decodeOptionalInput(
        map['maxRowsPerFile'],
        (value) => value,
      ),
      quoteAllText: pulumi.decodeOptionalInput(
        map['quoteAllText'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

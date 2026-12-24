// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Delimited text read settings.
class const DelimitedTextReadSettingsResponse({
  /// Compression settings.
  final pulumi.Input<dynamic>? compressionProperties,

  /// Indicates the number of non-empty rows to skip when reading data from input files. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? skipLineCount,

  /// The read setting type.
  /// Expected value is 'DelimitedTextReadSettings'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compressionProperties': ?compressionProperties,
      'skipLineCount': ?skipLineCount,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compressionProperties: pulumi.decodeOptionalInput(
        map['compressionProperties'],
        (value) => value,
      ),
      skipLineCount: pulumi.decodeOptionalInput(
        map['skipLineCount'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

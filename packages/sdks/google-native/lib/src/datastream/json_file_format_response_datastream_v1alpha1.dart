// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// JSON file format configuration.
class const JsonFileFormatResponseDatastreamV1alpha1({
  /// Compression of the loaded JSON file.
  required final pulumi.Input<String> compression,

  /// The schema file format along JSON data files.
  required final pulumi.Input<String> schemaFileFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compression': compression,
      'schemaFileFormat': schemaFileFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compression: pulumi.decodeInput(map['compression'], pulumi.decodeString),
      schemaFileFormat: pulumi.decodeInput(
        map['schemaFileFormat'],
        pulumi.decodeString,
      ),
    );
  }
}

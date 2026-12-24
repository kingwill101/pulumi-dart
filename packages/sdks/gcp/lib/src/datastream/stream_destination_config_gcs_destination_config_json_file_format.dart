// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamDestinationConfigGcsDestinationConfigJsonFileFormat({
  /// Compression of the loaded JSON file.
  /// Possible values are: `NO_COMPRESSION`, `GZIP`.
  final pulumi.Input<String?>? compression,

  /// The schema file format along JSON data files.
  /// Possible values are: `NO_SCHEMA_FILE`, `AVRO_SCHEMA_FILE`.
  final pulumi.Input<String?>? schemaFileFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compression': ?compression,
      'schemaFileFormat': ?schemaFileFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compression: pulumi.decodeOptionalInput(
        map['compression'],
        pulumi.decodeString,
      ),
      schemaFileFormat: pulumi.decodeOptionalInput(
        map['schemaFileFormat'],
        pulumi.decodeString,
      ),
    );
  }
}

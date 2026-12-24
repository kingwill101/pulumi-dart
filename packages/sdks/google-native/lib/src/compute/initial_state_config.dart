// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_content_buffer.dart';

/// Initial State for shielded instance, these are public keys which are safe to store in public
class const InitialStateConfig({
  /// The Key Database (db).
  final pulumi.Input<List<FileContentBuffer>?>? dbs,

  /// The forbidden key database (dbx).
  final pulumi.Input<List<FileContentBuffer>?>? dbxs,

  /// The Key Exchange Key (KEK).
  final pulumi.Input<List<FileContentBuffer>?>? keks,

  /// The Platform Key (PK).
  final pulumi.Input<FileContentBuffer?>? pk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbs':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileContentBuffer>,
            List<Map<String, dynamic>>
          >(
            dbs,
            (value) =>
                pulumi.Input.encodeList<
                  FileContentBuffer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dbxs':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileContentBuffer>,
            List<Map<String, dynamic>>
          >(
            dbxs,
            (value) =>
                pulumi.Input.encodeList<
                  FileContentBuffer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keks':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileContentBuffer>,
            List<Map<String, dynamic>>
          >(
            keks,
            (value) =>
                pulumi.Input.encodeList<
                  FileContentBuffer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pk':
          ?pulumi.Input.mapOptionalInputValue<
            FileContentBuffer,
            Map<String, dynamic>
          >(pk, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbs: pulumi.decodeOptionalInput(
        map['dbs'],
        (value) => pulumi.decodeObjectList(value, FileContentBuffer.fromMap),
      ),
      dbxs: pulumi.decodeOptionalInput(
        map['dbxs'],
        (value) => pulumi.decodeObjectList(value, FileContentBuffer.fromMap),
      ),
      keks: pulumi.decodeOptionalInput(
        map['keks'],
        (value) => pulumi.decodeObjectList(value, FileContentBuffer.fromMap),
      ),
      pk: pulumi.decodeOptionalObjectInput(
        map['pk'],
        FileContentBuffer.fromMap,
      ),
    );
  }
}

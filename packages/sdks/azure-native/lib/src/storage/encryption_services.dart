// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_service.dart';

/// A list of services that support encryption.
class const EncryptionServices({
  /// The encryption function of the blob storage service.
  final pulumi.Input<EncryptionService?>? blob,

  /// The encryption function of the file storage service.
  final pulumi.Input<EncryptionService?>? file,

  /// The encryption function of the queue storage service.
  final pulumi.Input<EncryptionService?>? queue,

  /// The encryption function of the table storage service.
  final pulumi.Input<EncryptionService?>? table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blob':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionService,
            Map<String, dynamic>
          >(blob, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionService,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'queue':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionService,
            Map<String, dynamic>
          >(queue, (value) => value.toMap()),
      'table':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionService,
            Map<String, dynamic>
          >(table, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blob: pulumi.decodeOptionalObjectInput(
        map['blob'],
        EncryptionService.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        EncryptionService.fromMap,
      ),
      queue: pulumi.decodeOptionalObjectInput(
        map['queue'],
        EncryptionService.fromMap,
      ),
      table: pulumi.decodeOptionalObjectInput(
        map['table'],
        EncryptionService.fromMap,
      ),
    );
  }
}

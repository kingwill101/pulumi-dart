// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_service_response.dart';

/// A list of services that support encryption.
class const EncryptionServicesResponse({
  /// The encryption function of the blob storage service.
  final pulumi.Input<EncryptionServiceResponse?>? blob,

  /// The encryption function of the file storage service.
  final pulumi.Input<EncryptionServiceResponse?>? file,

  /// The encryption function of the queue storage service.
  final pulumi.Input<EncryptionServiceResponse?>? queue,

  /// The encryption function of the table storage service.
  final pulumi.Input<EncryptionServiceResponse?>? table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blob':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionServiceResponse,
            Map<String, dynamic>
          >(blob, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionServiceResponse,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'queue':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionServiceResponse,
            Map<String, dynamic>
          >(queue, (value) => value.toMap()),
      'table':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionServiceResponse,
            Map<String, dynamic>
          >(table, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blob: pulumi.decodeOptionalObjectInput(
        map['blob'],
        EncryptionServiceResponse.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        EncryptionServiceResponse.fromMap,
      ),
      queue: pulumi.decodeOptionalObjectInput(
        map['queue'],
        EncryptionServiceResponse.fromMap,
      ),
      table: pulumi.decodeOptionalObjectInput(
        map['table'],
        EncryptionServiceResponse.fromMap,
      ),
    );
  }
}

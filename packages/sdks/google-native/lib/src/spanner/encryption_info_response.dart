// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_response.dart';

/// Encryption information for a Cloud Spanner database or backup.
class const EncryptionInfoResponse({
  /// If present, the status of a recent encrypt/decrypt call on underlying data for this database or backup. Regardless of status, data is always encrypted at rest.
  required final pulumi.Input<StatusResponse> encryptionStatus,

  /// The type of encryption.
  required final pulumi.Input<String> encryptionType,

  /// A Cloud KMS key version that is being used to protect the database or backup.
  required final pulumi.Input<String> kmsKeyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionStatus':
          pulumi.Input.mapInputValue<StatusResponse, Map<String, dynamic>>(
            encryptionStatus,
            (value) => value.toMap(),
          ),
      'encryptionType': encryptionType,
      'kmsKeyVersion': kmsKeyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionStatus: pulumi.decodeObjectInput(
        map['encryptionStatus'],
        StatusResponse.fromMap,
      ),
      encryptionType: pulumi.decodeInput(
        map['encryptionType'],
        pulumi.decodeString,
      ),
      kmsKeyVersion: pulumi.decodeInput(
        map['kmsKeyVersion'],
        pulumi.decodeString,
      ),
    );
  }
}

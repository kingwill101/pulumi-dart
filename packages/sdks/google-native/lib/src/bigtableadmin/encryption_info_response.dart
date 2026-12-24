// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_response.dart';

/// Encryption information for a given resource. If this resource is protected with customer managed encryption, the in-use Cloud Key Management Service (Cloud KMS) key version is specified along with its status.
class const EncryptionInfoResponse({
  /// The status of encrypt/decrypt calls on underlying data for this resource. Regardless of status, the existing data is always encrypted at rest.
  required final pulumi.Input<StatusResponse> encryptionStatus,

  /// The type of encryption used to protect this resource.
  required final pulumi.Input<String> encryptionType,

  /// The version of the Cloud KMS key specified in the parent cluster that is in use for the data underlying this table.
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

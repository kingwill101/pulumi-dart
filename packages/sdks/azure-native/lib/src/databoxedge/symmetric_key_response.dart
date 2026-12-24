// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asymmetric_encrypted_secret_response.dart';

/// Symmetric key for authentication.
class const SymmetricKeyResponse({
  /// Connection string based on the symmetric key.
  final pulumi.Input<AsymmetricEncryptedSecretResponse?>? connectionString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString':
          ?pulumi.Input.mapOptionalInputValue<
            AsymmetricEncryptedSecretResponse,
            Map<String, dynamic>
          >(connectionString, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeOptionalObjectInput(
        map['connectionString'],
        AsymmetricEncryptedSecretResponse.fromMap,
      ),
    );
  }
}

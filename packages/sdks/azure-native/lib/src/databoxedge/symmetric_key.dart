// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asymmetric_encrypted_secret.dart';

/// Symmetric key for authentication.
class const SymmetricKey({
  /// Connection string based on the symmetric key.
  final pulumi.Input<AsymmetricEncryptedSecret?>? connectionString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString':
          ?pulumi.Input.mapOptionalInputValue<
            AsymmetricEncryptedSecret,
            Map<String, dynamic>
          >(connectionString, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeOptionalObjectInput(
        map['connectionString'],
        AsymmetricEncryptedSecret.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asymmetric_encrypted_secret.dart';

/// Image repository credential.
class const ImageRepositoryCredential({
  /// Image repository url (e.g.: mcr.microsoft.com).
  required final pulumi.Input<String> imageRepositoryUrl,

  /// Repository user password.
  final pulumi.Input<AsymmetricEncryptedSecret?>? password,

  /// Repository user name.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageRepositoryUrl': imageRepositoryUrl,
      'password':
          ?pulumi.Input.mapOptionalInputValue<
            AsymmetricEncryptedSecret,
            Map<String, dynamic>
          >(password, (value) => value.toMap()),
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageRepositoryUrl: pulumi.decodeInput(
        map['imageRepositoryUrl'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalObjectInput(
        map['password'],
        AsymmetricEncryptedSecret.fromMap,
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}

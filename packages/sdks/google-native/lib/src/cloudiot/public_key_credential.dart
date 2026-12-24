// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_key_credential_format.dart';

/// A public key format and data.
class const PublicKeyCredential({
  /// The format of the key.
  final pulumi.Input<PublicKeyCredentialFormat?>? format,

  /// The key data.
  final pulumi.Input<String?>? key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'format':
          ?pulumi.Input.mapOptionalInputValue<
            PublicKeyCredentialFormat,
            String
          >(format, (value) => value.wireValue),
      'key': ?key,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeEnumOptionalInput(
        map['format'],
        PublicKeyCredentialFormat.fromValue,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
    );
  }
}

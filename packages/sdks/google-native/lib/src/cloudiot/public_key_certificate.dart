// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_key_certificate_format.dart';

/// A public key certificate format and data.
class const PublicKeyCertificate({
  /// The certificate data.
  final pulumi.Input<String?>? certificate,

  /// The certificate format.
  final pulumi.Input<PublicKeyCertificateFormat?>? format,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'format':
          ?pulumi.Input.mapOptionalInputValue<
            PublicKeyCertificateFormat,
            String
          >(format, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeEnumOptionalInput(
        map['format'],
        PublicKeyCertificateFormat.fromValue,
      ),
    );
  }
}

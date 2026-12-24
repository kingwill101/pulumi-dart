// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_key_certificate_response.dart';

/// A server-stored registry credential used to validate device credentials.
class const RegistryCredentialResponse({
  /// A public key certificate used to verify the device credentials.
  required final pulumi.Input<PublicKeyCertificateResponse>
  publicKeyCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicKeyCertificate':
          pulumi.Input.mapInputValue<
            PublicKeyCertificateResponse,
            Map<String, dynamic>
          >(publicKeyCertificate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicKeyCertificate: pulumi.decodeObjectInput(
        map['publicKeyCertificate'],
        PublicKeyCertificateResponse.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_key_certificate.dart';

/// A server-stored registry credential used to validate device credentials.
class const RegistryCredential({
  /// A public key certificate used to verify the device credentials.
  final pulumi.Input<PublicKeyCertificate?>? publicKeyCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicKeyCertificate':
          ?pulumi.Input.mapOptionalInputValue<
            PublicKeyCertificate,
            Map<String, dynamic>
          >(publicKeyCertificate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicKeyCertificate: pulumi.decodeOptionalObjectInput(
        map['publicKeyCertificate'],
        PublicKeyCertificate.fromMap,
      ),
    );
  }
}

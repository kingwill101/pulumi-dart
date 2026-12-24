// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_certificates_certificate.dart';

/// Result data returned by getCertificates.
class const GetCertificatesResult({
  /// (list) List of all matching certificates. See `data.hcloud_certificate` for schema.
  final List<GetCertificatesCertificate>? certificates,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates': ?switch (certificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCertificatesCertificate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificates: pulumi.decodeOptional(
        map['certificates'],
        (value) =>
            pulumi.decodeObjectList(value, GetCertificatesCertificate.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}

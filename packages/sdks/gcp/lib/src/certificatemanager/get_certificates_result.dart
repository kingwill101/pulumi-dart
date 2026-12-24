// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_certificates_certificate.dart';

/// Result data returned by getCertificates.
class const GetCertificatesResult({
  /// A list of all retrieved certificates. See gcp.certificatemanager.Certificate resource for details of the available attributes.
  final List<GetCertificatesCertificate>? certificates,
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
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
      'filter': ?filter,
      'id': ?id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificates: pulumi.decodeOptional(
        map['certificates'],
        (value) =>
            pulumi.decodeObjectList(value, GetCertificatesCertificate.fromMap),
      ),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}

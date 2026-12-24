// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_pack_certificate_geo_restrictions.dart';

class const CertificatePackCertificate({
  /// Certificate bundle method.
  final pulumi.Input<String?>? bundleMethod,

  /// When the certificate from the authority expires.
  final pulumi.Input<String?>? expiresOn,

  /// Specify the region where your private key can be held locally.
  final pulumi.Input<CertificatePackCertificateGeoRestrictions?>?
  geoRestrictions,

  /// Hostnames covered by this certificate.
  final pulumi.Input<List<String>?>? hosts,

  /// Certificate identifier.
  final pulumi.Input<String?>? id,

  /// The certificate authority that issued the certificate.
  final pulumi.Input<String?>? issuer,

  /// When the certificate was last modified.
  final pulumi.Input<String?>? modifiedOn,

  /// The order/priority in which the certificate will be used.
  final pulumi.Input<double?>? priority,

  /// The type of hash used for the certificate.
  final pulumi.Input<String?>? signature,

  /// Certificate status.
  final pulumi.Input<String?>? status,

  /// When the certificate was uploaded to Cloudflare.
  final pulumi.Input<String?>? uploadedOn,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleMethod': ?bundleMethod,
      'expiresOn': ?expiresOn,
      'geoRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            CertificatePackCertificateGeoRestrictions,
            Map<String, dynamic>
          >(geoRestrictions, (value) => value.toMap()),
      'hosts': ?hosts,
      'id': ?id,
      'issuer': ?issuer,
      'modifiedOn': ?modifiedOn,
      'priority': ?priority,
      'signature': ?signature,
      'status': ?status,
      'uploadedOn': ?uploadedOn,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleMethod: pulumi.decodeOptionalInput(
        map['bundleMethod'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeOptionalInput(
        map['expiresOn'],
        pulumi.decodeString,
      ),
      geoRestrictions: pulumi.decodeOptionalObjectInput(
        map['geoRestrictions'],
        CertificatePackCertificateGeoRestrictions.fromMap,
      ),
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeNumber,
      ),
      signature: pulumi.decodeOptionalInput(
        map['signature'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      uploadedOn: pulumi.decodeOptionalInput(
        map['uploadedOn'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

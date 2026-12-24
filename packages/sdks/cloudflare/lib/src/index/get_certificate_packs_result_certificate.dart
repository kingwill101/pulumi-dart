// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_certificate_packs_result_certificate_geo_restrictions.dart';

class const GetCertificatePacksResultCertificate({
  /// Certificate bundle method.
  required final pulumi.Input<String> bundleMethod,

  /// When the certificate from the authority expires.
  required final pulumi.Input<String> expiresOn,

  /// Specify the region where your private key can be held locally.
  required final pulumi.Input<
    GetCertificatePacksResultCertificateGeoRestrictions
  >
  geoRestrictions,

  /// Hostnames covered by this certificate.
  required final pulumi.Input<List<String>> hosts,

  /// Certificate identifier.
  required final pulumi.Input<String> id,

  /// The certificate authority that issued the certificate.
  required final pulumi.Input<String> issuer,

  /// When the certificate was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// The order/priority in which the certificate will be used.
  required final pulumi.Input<double> priority,

  /// The type of hash used for the certificate.
  required final pulumi.Input<String> signature,

  /// Certificate status.
  required final pulumi.Input<String> status,

  /// When the certificate was uploaded to Cloudflare.
  required final pulumi.Input<String> uploadedOn,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleMethod': bundleMethod,
      'expiresOn': expiresOn,
      'geoRestrictions':
          pulumi.Input.mapInputValue<
            GetCertificatePacksResultCertificateGeoRestrictions,
            Map<String, dynamic>
          >(geoRestrictions, (value) => value.toMap()),
      'hosts': hosts,
      'id': id,
      'issuer': issuer,
      'modifiedOn': modifiedOn,
      'priority': priority,
      'signature': signature,
      'status': status,
      'uploadedOn': uploadedOn,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleMethod: pulumi.decodeInput(
        map['bundleMethod'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeInput(map['expiresOn'], pulumi.decodeString),
      geoRestrictions: pulumi.decodeObjectInput(
        map['geoRestrictions'],
        GetCertificatePacksResultCertificateGeoRestrictions.fromMap,
      ),
      hosts: pulumi.decodeInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeNumber),
      signature: pulumi.decodeInput(map['signature'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      uploadedOn: pulumi.decodeInput(map['uploadedOn'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

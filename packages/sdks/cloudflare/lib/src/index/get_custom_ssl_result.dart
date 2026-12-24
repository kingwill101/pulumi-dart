// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_custom_ssl_filter.dart';
import 'get_custom_ssl_geo_restrictions.dart';
import 'get_custom_ssl_keyless_server.dart';

/// Result data returned by getCustomSsl.
class const GetCustomSslResult({
  /// A ubiquitous bundle has the highest probability of being verified everywhere, even by clients using outdated or unusual trust stores. An optimal bundle uses the shortest chain and newest intermediates. And the force bundle verifies the chain, but does not otherwise modify it.
  /// Available values: "ubiquitous", "optimal", "force".
  final String? bundleMethod,

  /// Custom certificate identifier tag.
  final String? customCertificateId,

  /// The identifier for the Custom CSR that was used.
  final String? customCsrId,

  /// When the certificate from the authority expires.
  final String? expiresOn,
  final GetCustomSslFilter? filter,

  /// Specify the region where your private key can be held locally for optimal TLS performance. HTTPS connections to any excluded data center will still be fully encrypted, but will incur some latency while Keyless SSL is used to complete the handshake with the nearest allowed data center. Options allow distribution to only to U.S. data centers, only to E.U. data centers, or only to highest security data centers. Default distribution is to all Cloudflare datacenters, for optimal performance.
  final GetCustomSslGeoRestrictions? geoRestrictions,
  final List<String>? hosts,

  /// Custom certificate identifier tag.
  final String? id,

  /// The certificate authority that issued the certificate.
  final String? issuer,
  final GetCustomSslKeylessServer? keylessServer,

  /// When the certificate was last modified.
  final String? modifiedOn,

  /// The policy restrictions returned by the API. This field is returned in responses
  /// when a policy has been set. The API accepts the "policy" field in requests but
  /// returns this field as "policyRestrictions" in responses.
  final String? policyRestrictions,
  final double? priority,
  final String? signature,
  final String? status,
  final String? uploadedOn,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleMethod': ?bundleMethod,
      'customCertificateId': ?customCertificateId,
      'customCsrId': ?customCsrId,
      'expiresOn': ?expiresOn,
      'filter': ?filter?.toMap(),
      'geoRestrictions': ?geoRestrictions?.toMap(),
      'hosts': ?hosts,
      'id': ?id,
      'issuer': ?issuer,
      'keylessServer': ?keylessServer?.toMap(),
      'modifiedOn': ?modifiedOn,
      'policyRestrictions': ?policyRestrictions,
      'priority': ?priority,
      'signature': ?signature,
      'status': ?status,
      'uploadedOn': ?uploadedOn,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleMethod: pulumi.decodeOptional(
        map['bundleMethod'],
        pulumi.decodeString,
      ),
      customCertificateId: pulumi.decodeOptional(
        map['customCertificateId'],
        pulumi.decodeString,
      ),
      customCsrId: pulumi.decodeOptional(
        map['customCsrId'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeOptional(map['expiresOn'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetCustomSslFilter.fromMap,
      ),
      geoRestrictions: pulumi.decodeNullableObject(
        map['geoRestrictions'],
        GetCustomSslGeoRestrictions.fromMap,
      ),
      hosts: pulumi.decodeOptional(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      issuer: pulumi.decodeOptional(map['issuer'], pulumi.decodeString),
      keylessServer: pulumi.decodeNullableObject(
        map['keylessServer'],
        GetCustomSslKeylessServer.fromMap,
      ),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      policyRestrictions: pulumi.decodeOptional(
        map['policyRestrictions'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeNumber),
      signature: pulumi.decodeOptional(map['signature'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      uploadedOn: pulumi.decodeOptional(map['uploadedOn'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}

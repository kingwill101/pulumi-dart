// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_custom_ssls_result_geo_restrictions.dart';
import 'get_custom_ssls_result_keyless_server.dart';

class const GetCustomSslsResult({
  /// A ubiquitous bundle has the highest probability of being verified everywhere, even by clients using outdated or unusual trust stores. An optimal bundle uses the shortest chain and newest intermediates. And the force bundle verifies the chain, but does not otherwise modify it.
  /// Available values: "ubiquitous", "optimal", "force".
  required final pulumi.Input<String> bundleMethod,

  /// The identifier for the Custom CSR that was used.
  required final pulumi.Input<String> customCsrId,

  /// When the certificate from the authority expires.
  required final pulumi.Input<String> expiresOn,

  /// Specify the region where your private key can be held locally for optimal TLS performance. HTTPS connections to any excluded data center will still be fully encrypted, but will incur some latency while Keyless SSL is used to complete the handshake with the nearest allowed data center. Options allow distribution to only to U.S. data centers, only to E.U. data centers, or only to highest security data centers. Default distribution is to all Cloudflare datacenters, for optimal performance.
  required final pulumi.Input<GetCustomSslsResultGeoRestrictions>
  geoRestrictions,
  required final pulumi.Input<List<String>> hosts,

  /// Custom certificate identifier tag.
  required final pulumi.Input<String> id,

  /// The certificate authority that issued the certificate.
  required final pulumi.Input<String> issuer,
  required final pulumi.Input<GetCustomSslsResultKeylessServer> keylessServer,

  /// When the certificate was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// The policy restrictions returned by the API. This field is returned in responses
  /// when a policy has been set. The API accepts the "policy" field in requests but
  /// returns this field as "policyRestrictions" in responses.
  required final pulumi.Input<String> policyRestrictions,

  /// The order/priority in which the certificate will be used in a request. The higher priority will break ties across overlapping 'legacy_custom' certificates, but 'legacy_custom' certificates will always supercede 'sni_custom' certificates.
  required final pulumi.Input<double> priority,

  /// The type of hash used for the certificate.
  required final pulumi.Input<String> signature,

  /// Status of the zone's custom SSL.
  /// Available values: "active", "expired", "deleted", "pending", "initializing".
  required final pulumi.Input<String> status,

  /// When the certificate was uploaded to Cloudflare.
  required final pulumi.Input<String> uploadedOn,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleMethod': bundleMethod,
      'customCsrId': customCsrId,
      'expiresOn': expiresOn,
      'geoRestrictions':
          pulumi.Input.mapInputValue<
            GetCustomSslsResultGeoRestrictions,
            Map<String, dynamic>
          >(geoRestrictions, (value) => value.toMap()),
      'hosts': hosts,
      'id': id,
      'issuer': issuer,
      'keylessServer':
          pulumi.Input.mapInputValue<
            GetCustomSslsResultKeylessServer,
            Map<String, dynamic>
          >(keylessServer, (value) => value.toMap()),
      'modifiedOn': modifiedOn,
      'policyRestrictions': policyRestrictions,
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
      customCsrId: pulumi.decodeInput(map['customCsrId'], pulumi.decodeString),
      expiresOn: pulumi.decodeInput(map['expiresOn'], pulumi.decodeString),
      geoRestrictions: pulumi.decodeObjectInput(
        map['geoRestrictions'],
        GetCustomSslsResultGeoRestrictions.fromMap,
      ),
      hosts: pulumi.decodeInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      keylessServer: pulumi.decodeObjectInput(
        map['keylessServer'],
        GetCustomSslsResultKeylessServer.fromMap,
      ),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      policyRestrictions: pulumi.decodeInput(
        map['policyRestrictions'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeNumber),
      signature: pulumi.decodeInput(map['signature'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      uploadedOn: pulumi.decodeInput(map['uploadedOn'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

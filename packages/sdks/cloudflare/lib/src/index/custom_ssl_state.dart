// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_ssl_geo_restrictions.dart';
import 'custom_ssl_keyless_server.dart';

/// Input properties used for looking up and filtering CustomSsl resources.
class const CustomSslState({
  /// A ubiquitous bundle has the highest probability of being verified everywhere, even by clients using outdated or unusual trust stores. An optimal bundle uses the shortest chain and newest intermediates. And the force bundle verifies the chain, but does not otherwise modify it.
  /// Available values: "ubiquitous", "optimal", "force".
  final pulumi.Input<String?>? bundleMethod,

  /// The zone's SSL certificate or certificate and the intermediate(s).
  final pulumi.Input<String?>? certificate,

  /// The identifier for the Custom CSR that was used.
  final pulumi.Input<String?>? customCsrId,

  /// The environment to deploy the certificate to.
  /// Available values: "staging", "production".
  final pulumi.Input<String?>? deploy,

  /// When the certificate from the authority expires.
  final pulumi.Input<String?>? expiresOn,

  /// Specify the region where your private key can be held locally for optimal TLS performance. HTTPS connections to any excluded data center will still be fully encrypted, but will incur some latency while Keyless SSL is used to complete the handshake with the nearest allowed data center. Options allow distribution to only to U.S. data centers, only to E.U. data centers, or only to highest security data centers. Default distribution is to all Cloudflare datacenters, for optimal performance.
  final pulumi.Input<CustomSslGeoRestrictions?>? geoRestrictions,
  final pulumi.Input<List<String>?>? hosts,

  /// The certificate authority that issued the certificate.
  final pulumi.Input<String?>? issuer,
  final pulumi.Input<CustomSslKeylessServer?>? keylessServer,

  /// When the certificate was last modified.
  final pulumi.Input<String?>? modifiedOn,

  /// Specify the policy that determines the region where your private key will be held locally. HTTPS connections to any excluded data center will still be fully encrypted, but will incur some latency while Keyless SSL is used to complete the handshake with the nearest allowed data center. Any combination of countries, specified by their two letter country code (https://en.wikipedia.org/wiki/ISO*3166-1*alpha-2#Officially*assigned*code*elements) can be chosen, such as 'country: IN', as well as 'region: EU' which refers to the EU region. If there are too few data centers satisfying the policy, it will be rejected.
  /// Note: The API accepts this field as either "policy" or "policy*restrictions" in requests. Responses return this field as "policyRestrictions".
  final pulumi.Input<String?>? policy,

  /// The policy restrictions returned by the API. This field is returned in responses
  /// when a policy has been set. The API accepts the "policy" field in requests but
  /// returns this field as "policyRestrictions" in responses.
  final pulumi.Input<String?>? policyRestrictions,

  /// The order/priority in which the certificate will be used in a request. The higher priority will break ties across overlapping 'legacy_custom' certificates, but 'legacy_custom' certificates will always supercede 'sni_custom' certificates.
  final pulumi.Input<double?>? priority,

  /// The zone's private key. Not required if custom*csr*id is provided, in which case the private key is retrieved from the CSR record held by Cloudflare.
  final pulumi.Input<String?>? privateKey,

  /// The type of hash used for the certificate.
  final pulumi.Input<String?>? signature,

  /// Status of the zone's custom SSL.
  /// Available values: "active", "expired", "deleted", "pending", "initializing".
  final pulumi.Input<String?>? status,

  /// The type 'legacy*custom' enables support for legacy clients which do not include SNI in the TLS handshake.
  /// Available values: "legacy*custom", "sniCustom".
  final pulumi.Input<String?>? type,

  /// When the certificate was uploaded to Cloudflare.
  final pulumi.Input<String?>? uploadedOn,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleMethod': ?bundleMethod,
      'certificate': ?certificate,
      'customCsrId': ?customCsrId,
      'deploy': ?deploy,
      'expiresOn': ?expiresOn,
      'geoRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            CustomSslGeoRestrictions,
            Map<String, dynamic>
          >(geoRestrictions, (value) => value.toMap()),
      'hosts': ?hosts,
      'issuer': ?issuer,
      'keylessServer':
          ?pulumi.Input.mapOptionalInputValue<
            CustomSslKeylessServer,
            Map<String, dynamic>
          >(keylessServer, (value) => value.toMap()),
      'modifiedOn': ?modifiedOn,
      'policy': ?policy,
      'policyRestrictions': ?policyRestrictions,
      'priority': ?priority,
      'privateKey': ?privateKey,
      'signature': ?signature,
      'status': ?status,
      'type': ?type,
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
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      customCsrId: pulumi.decodeOptionalInput(
        map['customCsrId'],
        pulumi.decodeString,
      ),
      deploy: pulumi.decodeOptionalInput(map['deploy'], pulumi.decodeString),
      expiresOn: pulumi.decodeOptionalInput(
        map['expiresOn'],
        pulumi.decodeString,
      ),
      geoRestrictions: pulumi.decodeOptionalObjectInput(
        map['geoRestrictions'],
        CustomSslGeoRestrictions.fromMap,
      ),
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      keylessServer: pulumi.decodeOptionalObjectInput(
        map['keylessServer'],
        CustomSslKeylessServer.fromMap,
      ),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      policyRestrictions: pulumi.decodeOptionalInput(
        map['policyRestrictions'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeNumber,
      ),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      signature: pulumi.decodeOptionalInput(
        map['signature'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      uploadedOn: pulumi.decodeOptionalInput(
        map['uploadedOn'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_ssl_geo_restrictions.dart';

/// {@template pulumi_index_custom_ssl_custom_ssl_args_doc}
/// The set of arguments for CustomSsl.
/// {@endtemplate}
/// {@macro pulumi_index_custom_ssl_custom_ssl_args_doc}
class const CustomSslArgs({
  /// A ubiquitous bundle has the highest probability of being verified everywhere, even by clients using outdated or unusual trust stores. An optimal bundle uses the shortest chain and newest intermediates. And the force bundle verifies the chain, but does not otherwise modify it.
  /// Available values: "ubiquitous", "optimal", "force".
  final pulumi.Input<String?>? bundleMethod,

  /// The zone's SSL certificate or certificate and the intermediate(s).
  required final pulumi.Input<String> certificate,

  /// The identifier for the Custom CSR that was used.
  final pulumi.Input<String?>? customCsrId,

  /// The environment to deploy the certificate to.
  /// Available values: "staging", "production".
  final pulumi.Input<String?>? deploy,

  /// Specify the region where your private key can be held locally for optimal TLS performance. HTTPS connections to any excluded data center will still be fully encrypted, but will incur some latency while Keyless SSL is used to complete the handshake with the nearest allowed data center. Options allow distribution to only to U.S. data centers, only to E.U. data centers, or only to highest security data centers. Default distribution is to all Cloudflare datacenters, for optimal performance.
  final pulumi.Input<CustomSslGeoRestrictions?>? geoRestrictions,

  /// Specify the policy that determines the region where your private key will be held locally. HTTPS connections to any excluded data center will still be fully encrypted, but will incur some latency while Keyless SSL is used to complete the handshake with the nearest allowed data center. Any combination of countries, specified by their two letter country code (https://en.wikipedia.org/wiki/ISO*3166-1*alpha-2#Officially*assigned*code*elements) can be chosen, such as 'country: IN', as well as 'region: EU' which refers to the EU region. If there are too few data centers satisfying the policy, it will be rejected.
  /// Note: The API accepts this field as either "policy" or "policy*restrictions" in requests. Responses return this field as "policyRestrictions".
  final pulumi.Input<String?>? policy,

  /// The zone's private key. Not required if custom*csr*id is provided, in which case the private key is retrieved from the CSR record held by Cloudflare.
  final pulumi.Input<String?>? privateKey,

  /// The type 'legacy*custom' enables support for legacy clients which do not include SNI in the TLS handshake.
  /// Available values: "legacy*custom", "sniCustom".
  final pulumi.Input<String?>? type,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleMethod': ?bundleMethod,
      'certificate': certificate,
      'customCsrId': ?customCsrId,
      'deploy': ?deploy,
      'geoRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            CustomSslGeoRestrictions,
            Map<String, dynamic>
          >(geoRestrictions, (value) => value.toMap()),
      'policy': ?policy,
      'privateKey': ?privateKey,
      'type': ?type,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleMethod: pulumi.decodeOptionalInput(
        map['bundleMethod'],
        pulumi.decodeString,
      ),
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      customCsrId: pulumi.decodeOptionalInput(
        map['customCsrId'],
        pulumi.decodeString,
      ),
      deploy: pulumi.decodeOptionalInput(map['deploy'], pulumi.decodeString),
      geoRestrictions: pulumi.decodeOptionalObjectInput(
        map['geoRestrictions'],
        CustomSslGeoRestrictions.fromMap,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

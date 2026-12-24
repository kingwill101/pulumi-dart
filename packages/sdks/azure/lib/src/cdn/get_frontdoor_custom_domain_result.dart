// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_frontdoor_custom_domain_tl.dart';

/// Result data returned by getFrontdoorCustomDomain.
class const GetFrontdoorCustomDomainResult({
  /// The ID of the Front Door Profile which the Front Door Custom Domain is bound to.
  final String? cdnFrontdoorProfileId,

  /// The ID of the Azure DNS Zone which should be used for this Front Door Custom Domain.
  final String? dnsZoneId,

  /// The date and time that the token expires.
  final String? expirationDate,

  /// The host name of the domain.
  final String? hostName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? profileName,
  final String? resourceGroupName,

  /// A `tls` block as defined below.
  final List<GetFrontdoorCustomDomainTl>? tls,

  /// The challenge used for DNS TXT record or file based validation.
  final String? validationToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnFrontdoorProfileId': ?cdnFrontdoorProfileId,
      'dnsZoneId': ?dnsZoneId,
      'expirationDate': ?expirationDate,
      'hostName': ?hostName,
      'id': ?id,
      'name': ?name,
      'profileName': ?profileName,
      'resourceGroupName': ?resourceGroupName,
      'tls': ?switch (tls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFrontdoorCustomDomainTl,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'validationToken': ?validationToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnFrontdoorProfileId: pulumi.decodeOptional(
        map['cdnFrontdoorProfileId'],
        pulumi.decodeString,
      ),
      dnsZoneId: pulumi.decodeOptional(map['dnsZoneId'], pulumi.decodeString),
      expirationDate: pulumi.decodeOptional(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeOptional(map['hostName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      profileName: pulumi.decodeOptional(
        map['profileName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tls: pulumi.decodeOptional(
        map['tls'],
        (value) =>
            pulumi.decodeObjectList(value, GetFrontdoorCustomDomainTl.fromMap),
      ),
      validationToken: pulumi.decodeOptional(
        map['validationToken'],
        pulumi.decodeString,
      ),
    );
  }
}

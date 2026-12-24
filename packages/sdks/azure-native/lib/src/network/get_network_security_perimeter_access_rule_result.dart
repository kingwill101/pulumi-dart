// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'perimeter_based_access_rule_response.dart';
import 'subscription_id_response.dart';

/// Result data returned by getNetworkSecurityPerimeterAccessRule.
class const GetNetworkSecurityPerimeterAccessRuleResult({
  /// Inbound address prefixes (IPv4/IPv6)
  final List<String>? addressPrefixes,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Direction that specifies whether the access rules is inbound/outbound.
  final String? direction,

  /// Outbound rules email address format.
  final List<String>? emailAddresses,

  /// Outbound rules fully qualified domain name format.
  final List<String>? fullyQualifiedDomainNames,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// Rule specified by the perimeter id.
  final List<PerimeterBasedAccessRuleResponse>? networkSecurityPerimeters,

  /// Outbound rules phone number format.
  final List<String>? phoneNumbers,

  /// The provisioning state of the scope assignment resource.
  final String? provisioningState,

  /// Inbound rules service tag names.
  final List<String>? serviceTags,

  /// List of subscription ids
  final List<SubscriptionIdResponse>? subscriptions,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixes': ?addressPrefixes,
      'azureApiVersion': ?azureApiVersion,
      'direction': ?direction,
      'emailAddresses': ?emailAddresses,
      'fullyQualifiedDomainNames': ?fullyQualifiedDomainNames,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'networkSecurityPerimeters': ?switch (networkSecurityPerimeters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PerimeterBasedAccessRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'phoneNumbers': ?phoneNumbers,
      'provisioningState': ?provisioningState,
      'serviceTags': ?serviceTags,
      'subscriptions': ?switch (subscriptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubscriptionIdResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeOptional(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      emailAddresses: pulumi.decodeOptional(
        map['emailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fullyQualifiedDomainNames: pulumi.decodeOptional(
        map['fullyQualifiedDomainNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkSecurityPerimeters: pulumi.decodeOptional(
        map['networkSecurityPerimeters'],
        (value) => pulumi.decodeObjectList(
          value,
          PerimeterBasedAccessRuleResponse.fromMap,
        ),
      ),
      phoneNumbers: pulumi.decodeOptional(
        map['phoneNumbers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceTags: pulumi.decodeOptional(
        map['serviceTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subscriptions: pulumi.decodeOptional(
        map['subscriptions'],
        (value) =>
            pulumi.decodeObjectList(value, SubscriptionIdResponse.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_id.dart';

/// {@template pulumi_network_nsp_access_rule_args_doc}
/// The set of arguments for NspAccessRule.
/// {@endtemplate}
/// {@macro pulumi_network_nsp_access_rule_args_doc}
class const NspAccessRuleArgs({
  /// The name of the NSP access rule.
  final pulumi.Input<String?>? accessRuleName,

  /// Inbound address prefixes (IPv4/IPv6)
  final pulumi.Input<List<String>?>? addressPrefixes,

  /// Direction that specifies whether the access rules is inbound/outbound.
  final pulumi.Input<dynamic>? direction,

  /// Outbound rules email address format.
  final pulumi.Input<List<String>?>? emailAddresses,

  /// Outbound rules fully qualified domain name format.
  final pulumi.Input<List<String>?>? fullyQualifiedDomainNames,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the access rule that is unique within a profile. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The name of the network security perimeter.
  required final pulumi.Input<String> networkSecurityPerimeterName,

  /// Outbound rules phone number format.
  final pulumi.Input<List<String>?>? phoneNumbers,

  /// The name of the NSP profile.
  required final pulumi.Input<String> profileName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Inbound rules service tag names.
  final pulumi.Input<List<String>?>? serviceTags,

  /// List of subscription ids
  final pulumi.Input<List<SubscriptionId>?>? subscriptions,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRuleName': ?accessRuleName,
      'addressPrefixes': ?addressPrefixes,
      'direction': ?direction,
      'emailAddresses': ?emailAddresses,
      'fullyQualifiedDomainNames': ?fullyQualifiedDomainNames,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'networkSecurityPerimeterName': networkSecurityPerimeterName,
      'phoneNumbers': ?phoneNumbers,
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
      'serviceTags': ?serviceTags,
      'subscriptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriptionId>,
            List<Map<String, dynamic>>
          >(
            subscriptions,
            (value) =>
                pulumi.Input.encodeList<SubscriptionId, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRuleName: pulumi.decodeOptionalInput(
        map['accessRuleName'],
        pulumi.decodeString,
      ),
      addressPrefixes: pulumi.decodeOptionalInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      direction: pulumi.decodeOptionalInput(map['direction'], (value) => value),
      emailAddresses: pulumi.decodeOptionalInput(
        map['emailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fullyQualifiedDomainNames: pulumi.decodeOptionalInput(
        map['fullyQualifiedDomainNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkSecurityPerimeterName: pulumi.decodeInput(
        map['networkSecurityPerimeterName'],
        pulumi.decodeString,
      ),
      phoneNumbers: pulumi.decodeOptionalInput(
        map['phoneNumbers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceTags: pulumi.decodeOptionalInput(
        map['serviceTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subscriptions: pulumi.decodeOptionalInput(
        map['subscriptions'],
        (value) => pulumi.decodeObjectList(value, SubscriptionId.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

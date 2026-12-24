// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_security_perimeter_response.dart';
import 'nsp_access_rule_properties_subscriptions_item_response.dart';

/// Properties of Access Rule
class const NspAccessRulePropertiesResponse({
  /// Address prefixes in the CIDR format for inbound rules
  final pulumi.Input<List<String>?>? addressPrefixes,

  /// Direction of Access Rule
  final pulumi.Input<String?>? direction,

  /// Email addresses for outbound rules
  required final pulumi.Input<List<String>> emailAddresses,

  /// FQDN for outbound rules
  required final pulumi.Input<List<String>> fullyQualifiedDomainNames,

  /// NetworkSecurityPerimeters for inbound rules
  required final pulumi.Input<List<NetworkSecurityPerimeterResponse>>
  networkSecurityPerimeters,

  /// Phone numbers for outbound rules
  required final pulumi.Input<List<String>> phoneNumbers,

  /// Subscriptions for inbound rules
  final pulumi.Input<List<NspAccessRulePropertiesSubscriptionsItemResponse>?>?
  subscriptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixes': ?addressPrefixes,
      'direction': ?direction,
      'emailAddresses': emailAddresses,
      'fullyQualifiedDomainNames': fullyQualifiedDomainNames,
      'networkSecurityPerimeters':
          pulumi.Input.mapInputValue<
            List<NetworkSecurityPerimeterResponse>,
            List<Map<String, dynamic>>
          >(
            networkSecurityPerimeters,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkSecurityPerimeterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'phoneNumbers': phoneNumbers,
      'subscriptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<NspAccessRulePropertiesSubscriptionsItemResponse>,
            List<Map<String, dynamic>>
          >(
            subscriptions,
            (value) =>
                pulumi.Input.encodeList<
                  NspAccessRulePropertiesSubscriptionsItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeOptionalInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      emailAddresses: pulumi.decodeInput(
        map['emailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fullyQualifiedDomainNames: pulumi.decodeInput(
        map['fullyQualifiedDomainNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkSecurityPerimeters: pulumi.decodeInput(
        map['networkSecurityPerimeters'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkSecurityPerimeterResponse.fromMap,
        ),
      ),
      phoneNumbers: pulumi.decodeInput(
        map['phoneNumbers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subscriptions: pulumi.decodeOptionalInput(
        map['subscriptions'],
        (value) => pulumi.decodeObjectList(
          value,
          NspAccessRulePropertiesSubscriptionsItemResponse.fromMap,
        ),
      ),
    );
  }
}

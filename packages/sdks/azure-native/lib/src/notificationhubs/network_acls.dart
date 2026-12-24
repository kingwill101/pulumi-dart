// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_rule.dart';
import 'public_internet_authorization_rule.dart';

/// A collection of network authorization rules.
class const NetworkAcls({
  /// List of IP rules.
  final pulumi.Input<List<IpRule>?>? ipRules,

  /// A default (public Internet) network authorization rule, which contains rights if no other network rule matches.
  final pulumi.Input<PublicInternetAuthorizationRule?>? publicNetworkRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpRule>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) => pulumi.Input.encodeList<IpRule, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'publicNetworkRule':
          ?pulumi.Input.mapOptionalInputValue<
            PublicInternetAuthorizationRule,
            Map<String, dynamic>
          >(publicNetworkRule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeObjectList(value, IpRule.fromMap),
      ),
      publicNetworkRule: pulumi.decodeOptionalObjectInput(
        map['publicNetworkRule'],
        PublicInternetAuthorizationRule.fromMap,
      ),
    );
  }
}

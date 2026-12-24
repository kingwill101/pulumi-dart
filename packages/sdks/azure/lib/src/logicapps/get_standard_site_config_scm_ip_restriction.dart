// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_standard_site_config_scm_ip_restriction_headers.dart';

class const GetStandardSiteConfigScmIpRestriction({
  /// Does this restriction `Allow` or `Deny` access for this IP range.
  required final pulumi.Input<String> action,

  /// The `headers` block for this specific `ipRestriction` as defined below.
  required final pulumi.Input<GetStandardSiteConfigScmIpRestrictionHeaders>
  headers,

  /// The IP Address used for this IP Restriction in CIDR notation.
  required final pulumi.Input<String> ipAddress,

  /// The name of the Logic App.
  required final pulumi.Input<String> name,

  /// The priority for this IP Restriction. Restrictions are enforced in priority order.
  required final pulumi.Input<int> priority,

  /// The Service Tag used for this IP Restriction.
  required final pulumi.Input<String> serviceTag,

  /// The Virtual Network Subnet ID used for this IP Restriction.
  required final pulumi.Input<String> virtualNetworkSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'headers':
          pulumi.Input.mapInputValue<
            GetStandardSiteConfigScmIpRestrictionHeaders,
            Map<String, dynamic>
          >(headers, (value) => value.toMap()),
      'ipAddress': ipAddress,
      'name': name,
      'priority': priority,
      'serviceTag': serviceTag,
      'virtualNetworkSubnetId': virtualNetworkSubnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      headers: pulumi.decodeObjectInput(
        map['headers'],
        GetStandardSiteConfigScmIpRestrictionHeaders.fromMap,
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      serviceTag: pulumi.decodeInput(map['serviceTag'], pulumi.decodeString),
      virtualNetworkSubnetId: pulumi.decodeInput(
        map['virtualNetworkSubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}

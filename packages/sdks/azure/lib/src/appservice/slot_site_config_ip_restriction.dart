// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'slot_site_config_ip_restriction_headers.dart';

class const SlotSiteConfigIpRestriction({
  /// Does this restriction `Allow` or `Deny` access for this IP range. Defaults to `Allow`.
  final pulumi.Input<String?>? action,

  /// The `headers` block for this specific `ipRestriction` as defined below. The HTTP header filters are evaluated after the rule itself and both conditions must be true for the rule to apply.
  final pulumi.Input<SlotSiteConfigIpRestrictionHeaders?>? headers,

  /// The IP Address used for this IP Restriction in CIDR notation.
  final pulumi.Input<String?>? ipAddress,

  /// The name for this IP Restriction.
  final pulumi.Input<String?>? name,

  /// The priority for this IP Restriction. Restrictions are enforced in priority order. By default, priority is set to 65000 if not specified.
  final pulumi.Input<int?>? priority,

  /// The Service Tag used for this IP Restriction.
  final pulumi.Input<String?>? serviceTag,

  /// The Virtual Network Subnet ID used for this IP Restriction.
  ///
  /// &gt; **NOTE:** One of either `ipAddress`, `serviceTag` or `virtualNetworkSubnetId` must be specified
  final pulumi.Input<String?>? virtualNetworkSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            SlotSiteConfigIpRestrictionHeaders,
            Map<String, dynamic>
          >(headers, (value) => value.toMap()),
      'ipAddress': ?ipAddress,
      'name': ?name,
      'priority': ?priority,
      'serviceTag': ?serviceTag,
      'virtualNetworkSubnetId': ?virtualNetworkSubnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      headers: pulumi.decodeOptionalObjectInput(
        map['headers'],
        SlotSiteConfigIpRestrictionHeaders.fromMap,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      serviceTag: pulumi.decodeOptionalInput(
        map['serviceTag'],
        pulumi.decodeString,
      ),
      virtualNetworkSubnetId: pulumi.decodeOptionalInput(
        map['virtualNetworkSubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}

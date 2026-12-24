// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_site_config_scm_ip_restriction_headers.dart';

class const StandardSiteConfigScmIpRestriction({
  /// Does this restriction `Allow` or `Deny` access for this IP range. Defaults to `Allow`.
  final pulumi.Input<String?>? action,

  /// The Description of this IP Restriction.
  final pulumi.Input<String?>? description,

  /// The `headers` block for this specific `ipRestriction` as defined below.
  final pulumi.Input<StandardSiteConfigScmIpRestrictionHeaders?>? headers,

  /// The IP Address used for this IP Restriction in CIDR notation.
  final pulumi.Input<String?>? ipAddress,

  /// The name for this IP Restriction.
  final pulumi.Input<String?>? name,

  /// The priority for this IP Restriction. Restrictions are enforced in priority order. By default, the priority is set to `65000` if not specified.
  final pulumi.Input<int?>? priority,

  /// The Service Tag used for this IP Restriction.
  final pulumi.Input<String?>? serviceTag,

  /// The Virtual Network Subnet ID used for this IP Restriction.
  ///
  /// &gt; **Note:** One of either `ipAddress`, `serviceTag` or `virtualNetworkSubnetId` must be specified.
  final pulumi.Input<String?>? virtualNetworkSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'description': ?description,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            StandardSiteConfigScmIpRestrictionHeaders,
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
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalObjectInput(
        map['headers'],
        StandardSiteConfigScmIpRestrictionHeaders.fromMap,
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

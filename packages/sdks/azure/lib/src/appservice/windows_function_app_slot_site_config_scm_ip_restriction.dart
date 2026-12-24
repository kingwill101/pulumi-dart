// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_function_app_slot_site_config_scm_ip_restriction_headers.dart';

class const WindowsFunctionAppSlotSiteConfigScmIpRestriction({
  /// The action to take. Possible values are `Allow` or `Deny`. Defaults to `Allow`.
  final pulumi.Input<String?>? action,

  /// The Description of this IP Restriction.
  final pulumi.Input<String?>? description,

  /// a `headers` block as detailed below.
  final pulumi.Input<WindowsFunctionAppSlotSiteConfigScmIpRestrictionHeaders?>?
  headers,

  /// The CIDR notation of the IP or IP Range to match. For example: `10.0.0.0/24` or `192.168.10.1/32`
  final pulumi.Input<String?>? ipAddress,

  /// The name which should be used for this `ipRestriction`.
  final pulumi.Input<String?>? name,

  /// The priority value of this `ipRestriction`. Defaults to `65000`.
  final pulumi.Input<int?>? priority,

  /// The Service Tag used for this IP Restriction.
  final pulumi.Input<String?>? serviceTag,

  /// The Virtual Network Subnet ID used for this IP Restriction.
  ///
  /// &gt; **Note:** Exactly one of `ipAddress`, `serviceTag` or `virtualNetworkSubnetId` must be specified.
  final pulumi.Input<String?>? virtualNetworkSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'description': ?description,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsFunctionAppSlotSiteConfigScmIpRestrictionHeaders,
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
        WindowsFunctionAppSlotSiteConfigScmIpRestrictionHeaders.fromMap,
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

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privatedns_get_dns_zone_get_dns_zone_args_doc}
/// Arguments for getDnsZone.
/// {@endtemplate}
/// {@macro pulumi_privatedns_get_dns_zone_get_dns_zone_args_doc}
class const GetDnsZoneArgs({
  /// The name of the Private DNS Zone.
  required final pulumi.Input<String> name,

  /// The Name of the Resource Group where the Private DNS Zone exists.
  /// If the Name of the Resource Group is not provided, the first Private DNS Zone from the list of Private
  /// DNS Zones in your subscription that matches `name` will be returned.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags for the zone.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oracledatabase_get_odb_dns_zone_get_odb_dns_zone_args_doc}
/// Arguments for getOdbDnsZone.
/// {@endtemplate}
/// {@macro pulumi_oracledatabase_get_odb_dns_zone_get_odb_dns_zone_args_doc}
class const GetOdbDnsZoneArgs({
  /// The location of the resource. If it is not provided, the provider default is used.
  final pulumi.Input<String?>? location,

  /// The ID of the ODB DNS Zone.
  required final pulumi.Input<String> odbDnsZoneId,

  /// The ID of the parent ODB Network.
  required final pulumi.Input<String> odbnetwork,

  /// The project to which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'odbDnsZoneId': odbDnsZoneId,
      'odbnetwork': odbnetwork,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      odbDnsZoneId: pulumi.decodeInput(
        map['odbDnsZoneId'],
        pulumi.decodeString,
      ),
      odbnetwork: pulumi.decodeInput(map['odbnetwork'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}

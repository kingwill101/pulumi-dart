// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_private_dns_zone_config_record_set.dart';

class const EndpointPrivateDnsZoneConfig({
  /// The ID of the Private DNS Zone Config.
  final pulumi.Input<String?>? id,

  /// Specifies the Name of the Private Endpoint. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Private DNS Zone that the config belongs to.
  final pulumi.Input<String?>? privateDnsZoneId,

  /// A `recordSets` block as defined below.
  final pulumi.Input<List<EndpointPrivateDnsZoneConfigRecordSet>?>? recordSets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'privateDnsZoneId': ?privateDnsZoneId,
      'recordSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointPrivateDnsZoneConfigRecordSet>,
            List<Map<String, dynamic>>
          >(
            recordSets,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointPrivateDnsZoneConfigRecordSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateDnsZoneId: pulumi.decodeOptionalInput(
        map['privateDnsZoneId'],
        pulumi.decodeString,
      ),
      recordSets: pulumi.decodeOptionalInput(
        map['recordSets'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointPrivateDnsZoneConfigRecordSet.fromMap,
        ),
      ),
    );
  }
}

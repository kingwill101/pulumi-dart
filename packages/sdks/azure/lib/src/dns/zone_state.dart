// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_soa_record.dart';

/// Input properties used for looking up and filtering Zone resources.
class const ZoneState({
  /// Maximum number of Records in the zone.
  final pulumi.Input<int?>? maxNumberOfRecordSets,

  /// The name of the DNS Zone. Must be a valid domain name. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A list of values that make up the NS record for the zone.
  final pulumi.Input<List<String>?>? nameServers,

  /// The number of records already in the zone.
  final pulumi.Input<int?>? numberOfRecordSets,

  /// Specifies the resource group where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `soaRecord` block as defined below.
  final pulumi.Input<ZoneSoaRecord?>? soaRecord,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxNumberOfRecordSets': ?maxNumberOfRecordSets,
      'name': ?name,
      'nameServers': ?nameServers,
      'numberOfRecordSets': ?numberOfRecordSets,
      'resourceGroupName': ?resourceGroupName,
      'soaRecord':
          ?pulumi.Input.mapOptionalInputValue<
            ZoneSoaRecord,
            Map<String, dynamic>
          >(soaRecord, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxNumberOfRecordSets: pulumi.decodeOptionalInput(
        map['maxNumberOfRecordSets'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nameServers: pulumi.decodeOptionalInput(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      numberOfRecordSets: pulumi.decodeOptionalInput(
        map['numberOfRecordSets'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      soaRecord: pulumi.decodeOptionalObjectInput(
        map['soaRecord'],
        ZoneSoaRecord.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

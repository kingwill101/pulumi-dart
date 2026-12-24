// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_soa_record.dart';

/// Input properties used for looking up and filtering Zone resources.
class const ZoneState({
  /// The maximum number of record sets that can be created in this Private DNS zone.
  final pulumi.Input<int?>? maxNumberOfRecordSets,

  /// The maximum number of virtual networks that can be linked to this Private DNS zone.
  final pulumi.Input<int?>? maxNumberOfVirtualNetworkLinks,

  /// The maximum number of virtual networks that can be linked to this Private DNS zone with registration enabled.
  final pulumi.Input<int?>? maxNumberOfVirtualNetworkLinksWithRegistration,

  /// The name of the Private DNS Zone. Must be a valid domain name. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** If you are going to be using the Private DNS Zone with a Private Endpoint the name of the Private DNS Zone must follow the **Private DNS Zone name** schema in the [product documentation](https://docs.microsoft.com/azure/private-link/private-endpoint-dns#virtual-network-and-on-premises-workloads-using-a-dns-forwarder) in order for the two resources to be connected successfully.
  final pulumi.Input<String?>? name,

  /// The current number of record sets in this Private DNS zone.
  final pulumi.Input<int?>? numberOfRecordSets,

  /// Specifies the resource group where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// An `soaRecord` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<ZoneSoaRecord?>? soaRecord,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxNumberOfRecordSets': ?maxNumberOfRecordSets,
      'maxNumberOfVirtualNetworkLinks': ?maxNumberOfVirtualNetworkLinks,
      'maxNumberOfVirtualNetworkLinksWithRegistration':
          ?maxNumberOfVirtualNetworkLinksWithRegistration,
      'name': ?name,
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
      maxNumberOfVirtualNetworkLinks: pulumi.decodeOptionalInput(
        map['maxNumberOfVirtualNetworkLinks'],
        pulumi.decodeInt,
      ),
      maxNumberOfVirtualNetworkLinksWithRegistration: pulumi
          .decodeOptionalInput(
            map['maxNumberOfVirtualNetworkLinksWithRegistration'],
            pulumi.decodeInt,
          ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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

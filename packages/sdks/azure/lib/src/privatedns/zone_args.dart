// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_soa_record.dart';

/// {@template pulumi_privatedns_zone_zone_args_doc}
/// The set of arguments for Zone.
/// {@endtemplate}
/// {@macro pulumi_privatedns_zone_zone_args_doc}
class const ZoneArgs({
  /// The name of the Private DNS Zone. Must be a valid domain name. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** If you are going to be using the Private DNS Zone with a Private Endpoint the name of the Private DNS Zone must follow the **Private DNS Zone name** schema in the [product documentation](https://docs.microsoft.com/azure/private-link/private-endpoint-dns#virtual-network-and-on-premises-workloads-using-a-dns-forwarder) in order for the two resources to be connected successfully.
  final pulumi.Input<String?>? name,

  /// Specifies the resource group where the resource exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// An `soaRecord` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<ZoneSoaRecord?>? soaRecord,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'resourceGroupName': resourceGroupName,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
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

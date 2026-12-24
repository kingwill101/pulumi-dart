// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bastion_host_ip_configuration.dart';

/// Input properties used for looking up and filtering BastionHost resources.
class const BastionHostState({
  /// Is Copy/Paste feature enabled for the Bastion Host. Defaults to `true`.
  final pulumi.Input<bool?>? copyPasteEnabled,

  /// The FQDN for the Bastion Host.
  final pulumi.Input<String?>? dnsName,

  /// Is File Copy feature enabled for the Bastion Host. Defaults to `false`.
  ///
  /// &gt; **Note:** `fileCopyEnabled` is only supported when `sku` is `Standard` or `Premium`.
  final pulumi.Input<bool?>? fileCopyEnabled,

  /// A `ipConfiguration` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<BastionHostIpConfiguration?>? ipConfiguration,

  /// Is IP Connect feature enabled for the Bastion Host. Defaults to `false`.
  ///
  /// &gt; **Note:** `ipConnectEnabled` is only supported when `sku` is `Standard` or `Premium`.
  final pulumi.Input<bool?>? ipConnectEnabled,

  /// Is Kerberos authentication feature enabled for the Bastion Host. Defaults to `false`.
  ///
  /// &gt; **Note:** `kerberosEnabled` is only supported when `sku` is `Standard` or `Premium`.
  final pulumi.Input<bool?>? kerberosEnabled,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created. Review [Azure Bastion Host FAQ](https://docs.microsoft.com/azure/bastion/bastion-faq) for supported locations.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Bastion Host. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Whether Private-Only deployment is enabled for the Bastion Host.
  final pulumi.Input<bool?>? privateOnlyEnabled,

  /// The name of the resource group in which to create the Bastion Host. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The number of scale units with which to provision the Bastion Host. Possible values are between `2` and `50`. Defaults to `2`.
  ///
  /// &gt; **Note:** `scaleUnits` only can be changed when `sku` is `Standard` or `Premium`. `scaleUnits` is always `2` when `sku` is `Basic`.
  final pulumi.Input<int?>? scaleUnits,

  /// Is Session Recording feature enabled for the Bastion Host. Defaults to `false`.
  ///
  /// &gt; **Note:** `sessionRecordingEnabled` is only supported when `sku` is `Premium`.
  final pulumi.Input<bool?>? sessionRecordingEnabled,

  /// Is Shareable Link feature enabled for the Bastion Host. Defaults to `false`.
  ///
  /// &gt; **Note:** `shareableLinkEnabled` is only supported when `sku` is `Standard` or `Premium`.
  final pulumi.Input<bool?>? shareableLinkEnabled,

  /// The SKU of the Bastion Host. Accepted values are `Developer`, `Basic`, `Standard` and `Premium`. Defaults to `Basic`.
  ///
  /// &gt; **Note:** Downgrading the SKU will force a new resource to be created.
  final pulumi.Input<String?>? sku,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Is Tunneling feature enabled for the Bastion Host. Defaults to `false`.
  ///
  /// &gt; **Note:** `tunnelingEnabled` is only supported when `sku` is `Standard` or `Premium`.
  final pulumi.Input<bool?>? tunnelingEnabled,

  /// The ID of the Virtual Network for the Developer Bastion Host. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? virtualNetworkId,

  /// Specifies a list of Availability Zones in which this Public Bastion Host should be located. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyPasteEnabled': ?copyPasteEnabled,
      'dnsName': ?dnsName,
      'fileCopyEnabled': ?fileCopyEnabled,
      'ipConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BastionHostIpConfiguration,
            Map<String, dynamic>
          >(ipConfiguration, (value) => value.toMap()),
      'ipConnectEnabled': ?ipConnectEnabled,
      'kerberosEnabled': ?kerberosEnabled,
      'location': ?location,
      'name': ?name,
      'privateOnlyEnabled': ?privateOnlyEnabled,
      'resourceGroupName': ?resourceGroupName,
      'scaleUnits': ?scaleUnits,
      'sessionRecordingEnabled': ?sessionRecordingEnabled,
      'shareableLinkEnabled': ?shareableLinkEnabled,
      'sku': ?sku,
      'tags': ?tags,
      'tunnelingEnabled': ?tunnelingEnabled,
      'virtualNetworkId': ?virtualNetworkId,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyPasteEnabled: pulumi.decodeOptionalInput(
        map['copyPasteEnabled'],
        pulumi.decodeBool,
      ),
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      fileCopyEnabled: pulumi.decodeOptionalInput(
        map['fileCopyEnabled'],
        pulumi.decodeBool,
      ),
      ipConfiguration: pulumi.decodeOptionalObjectInput(
        map['ipConfiguration'],
        BastionHostIpConfiguration.fromMap,
      ),
      ipConnectEnabled: pulumi.decodeOptionalInput(
        map['ipConnectEnabled'],
        pulumi.decodeBool,
      ),
      kerberosEnabled: pulumi.decodeOptionalInput(
        map['kerberosEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateOnlyEnabled: pulumi.decodeOptionalInput(
        map['privateOnlyEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scaleUnits: pulumi.decodeOptionalInput(
        map['scaleUnits'],
        pulumi.decodeInt,
      ),
      sessionRecordingEnabled: pulumi.decodeOptionalInput(
        map['sessionRecordingEnabled'],
        pulumi.decodeBool,
      ),
      shareableLinkEnabled: pulumi.decodeOptionalInput(
        map['shareableLinkEnabled'],
        pulumi.decodeBool,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tunnelingEnabled: pulumi.decodeOptionalInput(
        map['tunnelingEnabled'],
        pulumi.decodeBool,
      ),
      virtualNetworkId: pulumi.decodeOptionalInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

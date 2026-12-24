// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bastion_host_ipconfiguration.dart';
import 'bastion_host_properties_format_network_acls.dart';
import 'sku.dart';
import 'sub_resource.dart';

/// {@template pulumi_network_bastion_host_args_doc}
/// The set of arguments for BastionHost.
/// {@endtemplate}
/// {@macro pulumi_network_bastion_host_args_doc}
class BastionHostArgs {
  /// The name of the Bastion Host.
  final pulumi.Input<String?>? bastionHostName;

  /// Enable/Disable Copy/Paste feature of the Bastion Host resource.
  final pulumi.Input<bool?>? disableCopyPaste;

  /// FQDN for the endpoint on which bastion host is accessible.
  final pulumi.Input<String?>? dnsName;

  /// Enable/Disable File Copy feature of the Bastion Host resource.
  final pulumi.Input<bool?>? enableFileCopy;

  /// Enable/Disable IP Connect feature of the Bastion Host resource.
  final pulumi.Input<bool?>? enableIpConnect;

  /// Enable/Disable Kerberos feature of the Bastion Host resource.
  final pulumi.Input<bool?>? enableKerberos;

  /// Enable/Disable Private Only feature of the Bastion Host resource.
  final pulumi.Input<bool?>? enablePrivateOnlyBastion;

  /// Enable/Disable Session Recording feature of the Bastion Host resource.
  final pulumi.Input<bool?>? enableSessionRecording;

  /// Enable/Disable Shareable Link of the Bastion Host resource.
  final pulumi.Input<bool?>? enableShareableLink;

  /// Enable/Disable Tunneling feature of the Bastion Host resource.
  final pulumi.Input<bool?>? enableTunneling;

  /// Resource ID.
  final pulumi.Input<String?>? id;

  /// IP configuration of the Bastion Host resource.
  final pulumi.Input<List<BastionHostIPConfiguration>?>? ipConfigurations;

  /// Resource location.
  final pulumi.Input<String?>? location;
  final pulumi.Input<BastionHostPropertiesFormatNetworkAcls?>? networkAcls;

  /// The name of the resource group.
  final pulumi.Input<String> resourceGroupName;

  /// The scale units for the Bastion Host resource.
  final pulumi.Input<int?>? scaleUnits;

  /// The sku of this Bastion Host.
  final pulumi.Input<Sku?>? sku;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Reference to an existing virtual network required for Developer Bastion Host only.
  final pulumi.Input<SubResource?>? virtualNetwork;

  /// A list of availability zones denoting where the resource needs to come from.
  final pulumi.Input<List<String>?>? zones;

  /// Creates a new [BastionHostArgs].
  /// [bastionHostName] The name of the Bastion Host.
  /// [disableCopyPaste] Enable/Disable Copy/Paste feature of the Bastion Host resource.
  /// [dnsName] FQDN for the endpoint on which bastion host is accessible.
  /// [enableFileCopy] Enable/Disable File Copy feature of the Bastion Host resource.
  /// [enableIpConnect] Enable/Disable IP Connect feature of the Bastion Host resource.
  /// [enableKerberos] Enable/Disable Kerberos feature of the Bastion Host resource.
  /// [enablePrivateOnlyBastion] Enable/Disable Private Only feature of the Bastion Host resource.
  /// [enableSessionRecording] Enable/Disable Session Recording feature of the Bastion Host resource.
  /// [enableShareableLink] Enable/Disable Shareable Link of the Bastion Host resource.
  /// [enableTunneling] Enable/Disable Tunneling feature of the Bastion Host resource.
  /// [id] Resource ID.
  /// [ipConfigurations] IP configuration of the Bastion Host resource.
  /// [location] Resource location.
  /// [networkAcls] Optional.
  /// [resourceGroupName] The name of the resource group.
  /// [scaleUnits] The scale units for the Bastion Host resource.
  /// [sku] The sku of this Bastion Host.
  /// [tags] Resource tags.
  /// [virtualNetwork] Reference to an existing virtual network required for Developer Bastion Host only.
  /// [zones] A list of availability zones denoting where the resource needs to come from.
  new({
    this.bastionHostName,
    pulumi.Input<bool?>? disableCopyPaste,
    this.dnsName,
    pulumi.Input<bool?>? enableFileCopy,
    pulumi.Input<bool?>? enableIpConnect,
    pulumi.Input<bool?>? enableKerberos,
    pulumi.Input<bool?>? enablePrivateOnlyBastion,
    pulumi.Input<bool?>? enableSessionRecording,
    pulumi.Input<bool?>? enableShareableLink,
    pulumi.Input<bool?>? enableTunneling,
    this.id,
    this.ipConfigurations,
    this.location,
    this.networkAcls,
    required this.resourceGroupName,
    this.scaleUnits,
    this.sku,
    this.tags,
    this.virtualNetwork,
    this.zones,
  }) : disableCopyPaste = disableCopyPaste ?? pulumi.Input.fromValue(false),
       enableFileCopy = enableFileCopy ?? pulumi.Input.fromValue(false),
       enableIpConnect = enableIpConnect ?? pulumi.Input.fromValue(false),
       enableKerberos = enableKerberos ?? pulumi.Input.fromValue(false),
       enablePrivateOnlyBastion =
           enablePrivateOnlyBastion ?? pulumi.Input.fromValue(false),
       enableSessionRecording =
           enableSessionRecording ?? pulumi.Input.fromValue(false),
       enableShareableLink =
           enableShareableLink ?? pulumi.Input.fromValue(false),
       enableTunneling = enableTunneling ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bastionHostName': ?bastionHostName,
      'disableCopyPaste': ?disableCopyPaste,
      'dnsName': ?dnsName,
      'enableFileCopy': ?enableFileCopy,
      'enableIpConnect': ?enableIpConnect,
      'enableKerberos': ?enableKerberos,
      'enablePrivateOnlyBastion': ?enablePrivateOnlyBastion,
      'enableSessionRecording': ?enableSessionRecording,
      'enableShareableLink': ?enableShareableLink,
      'enableTunneling': ?enableTunneling,
      'id': ?id,
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<BastionHostIPConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  BastionHostIPConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'networkAcls':
          ?pulumi.Input.mapOptionalInputValue<
            BastionHostPropertiesFormatNetworkAcls,
            Map<String, dynamic>
          >(networkAcls, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'scaleUnits': ?scaleUnits,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'virtualNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(virtualNetwork, (value) => value.toMap()),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bastionHostName: pulumi.decodeOptionalInput(
        map['bastionHostName'],
        pulumi.decodeString,
      ),
      disableCopyPaste: pulumi.decodeOptionalInput(
        map['disableCopyPaste'],
        pulumi.decodeBool,
      ),
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      enableFileCopy: pulumi.decodeOptionalInput(
        map['enableFileCopy'],
        pulumi.decodeBool,
      ),
      enableIpConnect: pulumi.decodeOptionalInput(
        map['enableIpConnect'],
        pulumi.decodeBool,
      ),
      enableKerberos: pulumi.decodeOptionalInput(
        map['enableKerberos'],
        pulumi.decodeBool,
      ),
      enablePrivateOnlyBastion: pulumi.decodeOptionalInput(
        map['enablePrivateOnlyBastion'],
        pulumi.decodeBool,
      ),
      enableSessionRecording: pulumi.decodeOptionalInput(
        map['enableSessionRecording'],
        pulumi.decodeBool,
      ),
      enableShareableLink: pulumi.decodeOptionalInput(
        map['enableShareableLink'],
        pulumi.decodeBool,
      ),
      enableTunneling: pulumi.decodeOptionalInput(
        map['enableTunneling'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, BastionHostIPConfiguration.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkAcls: pulumi.decodeOptionalObjectInput(
        map['networkAcls'],
        BastionHostPropertiesFormatNetworkAcls.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scaleUnits: pulumi.decodeOptionalInput(
        map['scaleUnits'],
        pulumi.decodeInt,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetwork: pulumi.decodeOptionalObjectInput(
        map['virtualNetwork'],
        SubResource.fromMap,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

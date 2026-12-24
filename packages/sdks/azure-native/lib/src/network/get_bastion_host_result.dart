// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bastion_host_ipconfiguration_response.dart';
import 'bastion_host_properties_format_response_network_acls.dart';
import 'sku_response.dart';
import 'sub_resource_response.dart';

/// Result data returned by getBastionHost.
class GetBastionHostResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Enable/Disable Copy/Paste feature of the Bastion Host resource.
  final bool? disableCopyPaste;

  /// FQDN for the endpoint on which bastion host is accessible.
  final String? dnsName;

  /// Enable/Disable File Copy feature of the Bastion Host resource.
  final bool? enableFileCopy;

  /// Enable/Disable IP Connect feature of the Bastion Host resource.
  final bool? enableIpConnect;

  /// Enable/Disable Kerberos feature of the Bastion Host resource.
  final bool? enableKerberos;

  /// Enable/Disable Private Only feature of the Bastion Host resource.
  final bool? enablePrivateOnlyBastion;

  /// Enable/Disable Session Recording feature of the Bastion Host resource.
  final bool? enableSessionRecording;

  /// Enable/Disable Shareable Link of the Bastion Host resource.
  final bool? enableShareableLink;

  /// Enable/Disable Tunneling feature of the Bastion Host resource.
  final bool? enableTunneling;

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag;

  /// Resource ID.
  final String? id;

  /// IP configuration of the Bastion Host resource.
  final List<BastionHostIPConfigurationResponse>? ipConfigurations;

  /// Resource location.
  final String? location;

  /// Resource name.
  final String? name;
  final BastionHostPropertiesFormatResponseNetworkAcls? networkAcls;

  /// The provisioning state of the bastion host resource.
  final String? provisioningState;

  /// The scale units for the Bastion Host resource.
  final int? scaleUnits;

  /// The sku of this Bastion Host.
  final SkuResponse? sku;

  /// Resource tags.
  final Map<String, String>? tags;

  /// Resource type.
  final String? type;

  /// Reference to an existing virtual network required for Developer Bastion Host only.
  final SubResourceResponse? virtualNetwork;

  /// A list of availability zones denoting where the resource needs to come from.
  final List<String>? zones;

  /// Creates a new [GetBastionHostResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [disableCopyPaste] Enable/Disable Copy/Paste feature of the Bastion Host resource.
  /// [dnsName] FQDN for the endpoint on which bastion host is accessible.
  /// [enableFileCopy] Enable/Disable File Copy feature of the Bastion Host resource.
  /// [enableIpConnect] Enable/Disable IP Connect feature of the Bastion Host resource.
  /// [enableKerberos] Enable/Disable Kerberos feature of the Bastion Host resource.
  /// [enablePrivateOnlyBastion] Enable/Disable Private Only feature of the Bastion Host resource.
  /// [enableSessionRecording] Enable/Disable Session Recording feature of the Bastion Host resource.
  /// [enableShareableLink] Enable/Disable Shareable Link of the Bastion Host resource.
  /// [enableTunneling] Enable/Disable Tunneling feature of the Bastion Host resource.
  /// [etag] A unique read-only string that changes whenever the resource is updated.
  /// [id] Resource ID.
  /// [ipConfigurations] IP configuration of the Bastion Host resource.
  /// [location] Resource location.
  /// [name] Resource name.
  /// [networkAcls] Optional.
  /// [provisioningState] The provisioning state of the bastion host resource.
  /// [scaleUnits] The scale units for the Bastion Host resource.
  /// [sku] The sku of this Bastion Host.
  /// [tags] Resource tags.
  /// [type] Resource type.
  /// [virtualNetwork] Reference to an existing virtual network required for Developer Bastion Host only.
  /// [zones] A list of availability zones denoting where the resource needs to come from.
  new({
    this.azureApiVersion,
    bool? disableCopyPaste,
    this.dnsName,
    bool? enableFileCopy,
    bool? enableIpConnect,
    bool? enableKerberos,
    bool? enablePrivateOnlyBastion,
    bool? enableSessionRecording,
    bool? enableShareableLink,
    bool? enableTunneling,
    this.etag,
    this.id,
    this.ipConfigurations,
    this.location,
    this.name,
    this.networkAcls,
    this.provisioningState,
    this.scaleUnits,
    this.sku,
    this.tags,
    this.type,
    this.virtualNetwork,
    this.zones,
  }) : disableCopyPaste = disableCopyPaste ?? false,
       enableFileCopy = enableFileCopy ?? false,
       enableIpConnect = enableIpConnect ?? false,
       enableKerberos = enableKerberos ?? false,
       enablePrivateOnlyBastion = enablePrivateOnlyBastion ?? false,
       enableSessionRecording = enableSessionRecording ?? false,
       enableShareableLink = enableShareableLink ?? false,
       enableTunneling = enableTunneling ?? false;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'disableCopyPaste': ?disableCopyPaste,
      'dnsName': ?dnsName,
      'enableFileCopy': ?enableFileCopy,
      'enableIpConnect': ?enableIpConnect,
      'enableKerberos': ?enableKerberos,
      'enablePrivateOnlyBastion': ?enablePrivateOnlyBastion,
      'enableSessionRecording': ?enableSessionRecording,
      'enableShareableLink': ?enableShareableLink,
      'enableTunneling': ?enableTunneling,
      'etag': ?etag,
      'id': ?id,
      'ipConfigurations': ?switch (ipConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            BastionHostIPConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'networkAcls': ?networkAcls?.toMap(),
      'provisioningState': ?provisioningState,
      'scaleUnits': ?scaleUnits,
      'sku': ?sku?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'virtualNetwork': ?virtualNetwork?.toMap(),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      disableCopyPaste: pulumi.decodeOptional(
        map['disableCopyPaste'],
        pulumi.decodeBool,
      ),
      dnsName: pulumi.decodeOptional(map['dnsName'], pulumi.decodeString),
      enableFileCopy: pulumi.decodeOptional(
        map['enableFileCopy'],
        pulumi.decodeBool,
      ),
      enableIpConnect: pulumi.decodeOptional(
        map['enableIpConnect'],
        pulumi.decodeBool,
      ),
      enableKerberos: pulumi.decodeOptional(
        map['enableKerberos'],
        pulumi.decodeBool,
      ),
      enablePrivateOnlyBastion: pulumi.decodeOptional(
        map['enablePrivateOnlyBastion'],
        pulumi.decodeBool,
      ),
      enableSessionRecording: pulumi.decodeOptional(
        map['enableSessionRecording'],
        pulumi.decodeBool,
      ),
      enableShareableLink: pulumi.decodeOptional(
        map['enableShareableLink'],
        pulumi.decodeBool,
      ),
      enableTunneling: pulumi.decodeOptional(
        map['enableTunneling'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptional(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          BastionHostIPConfigurationResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkAcls: pulumi.decodeNullableObject(
        map['networkAcls'],
        BastionHostPropertiesFormatResponseNetworkAcls.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scaleUnits: pulumi.decodeOptional(map['scaleUnits'], pulumi.decodeInt),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualNetwork: pulumi.decodeNullableObject(
        map['virtualNetwork'],
        SubResourceResponse.fromMap,
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

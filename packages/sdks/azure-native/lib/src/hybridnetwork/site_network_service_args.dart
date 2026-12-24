// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity.dart';
import 'site_network_service_properties_format.dart';
import 'sku.dart';

/// {@template pulumi_hybridnetwork_site_network_service_args_doc}
/// The set of arguments for SiteNetworkService.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_site_network_service_args_doc}
class const SiteNetworkServiceArgs({
  /// The managed identity of the Site network service, if configured.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Site network service properties.
  final pulumi.Input<SiteNetworkServicePropertiesFormat?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the site network service.
  final pulumi.Input<String?>? siteNetworkServiceName,

  /// Sku of the site network service.
  final pulumi.Input<Sku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SiteNetworkServicePropertiesFormat,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'siteNetworkServiceName': ?siteNetworkServiceName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        SiteNetworkServicePropertiesFormat.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteNetworkServiceName: pulumi.decodeOptionalInput(
        map['siteNetworkServiceName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

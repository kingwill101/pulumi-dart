// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_node_property.dart';

/// {@template pulumi_connectedcache_enterprise_mcc_cache_nodes_operation_args_doc}
/// The set of arguments for EnterpriseMccCacheNodesOperation.
/// {@endtemplate}
/// {@macro pulumi_connectedcache_enterprise_mcc_cache_nodes_operation_args_doc}
class const EnterpriseMccCacheNodesOperationArgs({
  /// Name of the ConnectedCache resource
  final pulumi.Input<String?>? cacheNodeResourceName,

  /// Name of the Customer resource
  required final pulumi.Input<String> customerResourceName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The resource-specific properties for this resource.
  final pulumi.Input<CacheNodeProperty?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheNodeResourceName': ?cacheNodeResourceName,
      'customerResourceName': customerResourceName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            CacheNodeProperty,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheNodeResourceName: pulumi.decodeOptionalInput(
        map['cacheNodeResourceName'],
        pulumi.decodeString,
      ),
      customerResourceName: pulumi.decodeInput(
        map['customerResourceName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        CacheNodeProperty.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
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

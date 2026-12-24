// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment.dart';
import 'pool_type.dart';
import 'resources.dart';

/// {@template pulumi_containerstorage_pool_args_doc}
/// The set of arguments for Pool.
/// {@endtemplate}
/// {@macro pulumi_containerstorage_pool_args_doc}
class const PoolArgs({
  /// List of resources that should have access to the pool. Typically ARM references to AKS clusters or ACI Container Groups. For local and standard this must be a single reference. For ElasticSAN there can be many.
  final pulumi.Input<List<Assignment>?>? assignments,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Pool Object
  final pulumi.Input<String?>? poolName,

  /// Type of the Pool: ephemeralDisk, azureDisk, or elasticsan.
  required final pulumi.Input<PoolType> poolType,

  /// ReclaimPolicy defines what happens to the backend storage when StoragePool is deleted
  final pulumi.Input<dynamic>? reclaimPolicy,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resources represent the resources the pool should have.
  final pulumi.Input<Resources?>? resources,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// List of availability zones that resources can be created in.
  final pulumi.Input<List<dynamic>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignments':
          ?pulumi.Input.mapOptionalInputValue<
            List<Assignment>,
            List<Map<String, dynamic>>
          >(
            assignments,
            (value) =>
                pulumi.Input.encodeList<Assignment, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'poolName': ?poolName,
      'poolType': pulumi.Input.mapInputValue<PoolType, Map<String, dynamic>>(
        poolType,
        (value) => value.toMap(),
      ),
      'reclaimPolicy': ?reclaimPolicy,
      'resourceGroupName': resourceGroupName,
      'resources':
          ?pulumi.Input.mapOptionalInputValue<Resources, Map<String, dynamic>>(
            resources,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignments: pulumi.decodeOptionalInput(
        map['assignments'],
        (value) => pulumi.decodeObjectList(value, Assignment.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      poolName: pulumi.decodeOptionalInput(
        map['poolName'],
        pulumi.decodeString,
      ),
      poolType: pulumi.decodeObjectInput(map['poolType'], PoolType.fromMap),
      reclaimPolicy: pulumi.decodeOptionalInput(
        map['reclaimPolicy'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        Resources.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}

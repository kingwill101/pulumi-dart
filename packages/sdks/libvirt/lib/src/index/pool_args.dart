// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_create.dart';
import 'pool_destroy.dart';
import 'pool_features.dart';
import 'pool_fs_commandline.dart';
import 'pool_rbd_commandline.dart';
import 'pool_refresh.dart';
import 'pool_source.dart';
import 'pool_target.dart';

/// {@template pulumi_index_pool_pool_args_doc}
/// The set of arguments for Pool.
/// {@endtemplate}
/// {@macro pulumi_index_pool_pool_args_doc}
class const PoolArgs({
  /// Specifies the unit type for the pool's allocated storage, defining measurement standards.
  final pulumi.Input<String?>? allocationUnit,

  /// Sets the unit type for measuring available storage within the pool.
  final pulumi.Input<String?>? availableUnit,

  /// Specifies the unit type for measuring the total capacity of the storage pool.
  final pulumi.Input<String?>? capacityUnit,

  /// Experimental: provider-specific lifecycle controls for create-time operations after pool definition. Subject to change in future releases.
  final pulumi.Input<PoolCreate?>? create,

  /// Experimental: provider-specific lifecycle controls for delete-time operations beyond undefine. Subject to change in future releases.
  final pulumi.Input<PoolDestroy?>? destroy,

  /// Defines optional features supported by the storage pool, enhancing functional capabilities.
  final pulumi.Input<PoolFeatures?>? features,
  final pulumi.Input<PoolFsCommandline?>? fsCommandline,

  /// Sets the unique name for the storage pool, required for identification on the host.
  final pulumi.Input<String?>? name,
  final pulumi.Input<PoolRbdCommandline?>? rbdCommandline,

  /// Controls the refresh behavior of the storage pool and associated volumes.
  final pulumi.Input<PoolRefresh?>? refresh,

  /// Source location for the storage pool
  final pulumi.Input<PoolSource?>? source,

  /// Target path and permissions for the storage pool
  final pulumi.Input<PoolTarget?>? target,

  /// Specifies the type of the storage pool being defined.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationUnit': ?allocationUnit,
      'availableUnit': ?availableUnit,
      'capacityUnit': ?capacityUnit,
      'create':
          ?pulumi.Input.mapOptionalInputValue<PoolCreate, Map<String, dynamic>>(
            create,
            (value) => value.toMap(),
          ),
      'destroy':
          ?pulumi.Input.mapOptionalInputValue<
            PoolDestroy,
            Map<String, dynamic>
          >(destroy, (value) => value.toMap()),
      'features':
          ?pulumi.Input.mapOptionalInputValue<
            PoolFeatures,
            Map<String, dynamic>
          >(features, (value) => value.toMap()),
      'fsCommandline':
          ?pulumi.Input.mapOptionalInputValue<
            PoolFsCommandline,
            Map<String, dynamic>
          >(fsCommandline, (value) => value.toMap()),
      'name': ?name,
      'rbdCommandline':
          ?pulumi.Input.mapOptionalInputValue<
            PoolRbdCommandline,
            Map<String, dynamic>
          >(rbdCommandline, (value) => value.toMap()),
      'refresh':
          ?pulumi.Input.mapOptionalInputValue<
            PoolRefresh,
            Map<String, dynamic>
          >(refresh, (value) => value.toMap()),
      'source':
          ?pulumi.Input.mapOptionalInputValue<PoolSource, Map<String, dynamic>>(
            source,
            (value) => value.toMap(),
          ),
      'target':
          ?pulumi.Input.mapOptionalInputValue<PoolTarget, Map<String, dynamic>>(
            target,
            (value) => value.toMap(),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationUnit: pulumi.decodeOptionalInput(
        map['allocationUnit'],
        pulumi.decodeString,
      ),
      availableUnit: pulumi.decodeOptionalInput(
        map['availableUnit'],
        pulumi.decodeString,
      ),
      capacityUnit: pulumi.decodeOptionalInput(
        map['capacityUnit'],
        pulumi.decodeString,
      ),
      create: pulumi.decodeOptionalObjectInput(
        map['create'],
        PoolCreate.fromMap,
      ),
      destroy: pulumi.decodeOptionalObjectInput(
        map['destroy'],
        PoolDestroy.fromMap,
      ),
      features: pulumi.decodeOptionalObjectInput(
        map['features'],
        PoolFeatures.fromMap,
      ),
      fsCommandline: pulumi.decodeOptionalObjectInput(
        map['fsCommandline'],
        PoolFsCommandline.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rbdCommandline: pulumi.decodeOptionalObjectInput(
        map['rbdCommandline'],
        PoolRbdCommandline.fromMap,
      ),
      refresh: pulumi.decodeOptionalObjectInput(
        map['refresh'],
        PoolRefresh.fromMap,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        PoolSource.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        PoolTarget.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

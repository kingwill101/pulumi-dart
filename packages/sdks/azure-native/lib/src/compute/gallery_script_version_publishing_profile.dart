// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_target_extended_location.dart';
import 'script_source.dart';
import 'target_region.dart';

/// The publishing profile of a gallery image version.
class const GalleryScriptVersionPublishingProfile({
  /// The end of life date of the gallery image version. This property can be used for decommissioning purposes. This property is updatable.
  final pulumi.Input<String?>? endOfLifeDate,

  /// If set to true, Virtual Machines deployed from the latest version of the Image Definition won't use this Image Version.
  final pulumi.Input<bool?>? excludeFromLatest,

  /// The number of replicas of the Image Version to be created per region. This property would take effect for a region when regionalReplicaCount is not specified. This property is updatable.
  final pulumi.Input<int?>? replicaCount,

  /// Optional parameter which specifies the mode to be used for replication. This property is not updatable.
  final pulumi.Input<dynamic>? replicationMode,

  /// The source script from which the Script Version is going to be created.
  required final pulumi.Input<ScriptSource> source,

  /// Specifies the strategy to be used when selecting the storage account type. Cannot be specified along with storageAccountType, but can be overridden per region by specifying targetRegions[].storageAccountType. This property is not updatable.
  final pulumi.Input<dynamic>? storageAccountStrategy,

  /// Specifies the storage account type to be used to store the image. Cannot be specified along with storageAccountStrategy. This property is not updatable.
  final pulumi.Input<dynamic>? storageAccountType,

  /// The target extended locations where the Image Version is going to be replicated to. This property is updatable.
  final pulumi.Input<List<GalleryTargetExtendedLocation>?>?
  targetExtendedLocations,

  /// The target regions where the Image Version is going to be replicated to. This property is updatable.
  final pulumi.Input<List<TargetRegion>?>? targetRegions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endOfLifeDate': ?endOfLifeDate,
      'excludeFromLatest': ?excludeFromLatest,
      'replicaCount': ?replicaCount,
      'replicationMode': ?replicationMode,
      'source': pulumi.Input.mapInputValue<ScriptSource, Map<String, dynamic>>(
        source,
        (value) => value.toMap(),
      ),
      'storageAccountStrategy': ?storageAccountStrategy,
      'storageAccountType': ?storageAccountType,
      'targetExtendedLocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<GalleryTargetExtendedLocation>,
            List<Map<String, dynamic>>
          >(
            targetExtendedLocations,
            (value) =>
                pulumi.Input.encodeList<
                  GalleryTargetExtendedLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetRegions':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetRegion>,
            List<Map<String, dynamic>>
          >(
            targetRegions,
            (value) =>
                pulumi.Input.encodeList<TargetRegion, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endOfLifeDate: pulumi.decodeOptionalInput(
        map['endOfLifeDate'],
        pulumi.decodeString,
      ),
      excludeFromLatest: pulumi.decodeOptionalInput(
        map['excludeFromLatest'],
        pulumi.decodeBool,
      ),
      replicaCount: pulumi.decodeOptionalInput(
        map['replicaCount'],
        pulumi.decodeInt,
      ),
      replicationMode: pulumi.decodeOptionalInput(
        map['replicationMode'],
        (value) => value,
      ),
      source: pulumi.decodeObjectInput(map['source'], ScriptSource.fromMap),
      storageAccountStrategy: pulumi.decodeOptionalInput(
        map['storageAccountStrategy'],
        (value) => value,
      ),
      storageAccountType: pulumi.decodeOptionalInput(
        map['storageAccountType'],
        (value) => value,
      ),
      targetExtendedLocations: pulumi.decodeOptionalInput(
        map['targetExtendedLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          GalleryTargetExtendedLocation.fromMap,
        ),
      ),
      targetRegions: pulumi.decodeOptionalInput(
        map['targetRegions'],
        (value) => pulumi.decodeObjectList(value, TargetRegion.fromMap),
      ),
    );
  }
}

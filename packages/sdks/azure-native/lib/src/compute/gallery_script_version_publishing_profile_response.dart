// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_target_extended_location_response.dart';
import 'script_source_response.dart';
import 'target_region_response.dart';

/// The publishing profile of a gallery image version.
class const GalleryScriptVersionPublishingProfileResponse({
  /// The end of life date of the gallery image version. This property can be used for decommissioning purposes. This property is updatable.
  final pulumi.Input<String?>? endOfLifeDate,

  /// If set to true, Virtual Machines deployed from the latest version of the Image Definition won't use this Image Version.
  final pulumi.Input<bool?>? excludeFromLatest,

  /// The timestamp for when the gallery image version is published.
  required final pulumi.Input<String> publishedDate,

  /// The number of replicas of the Image Version to be created per region. This property would take effect for a region when regionalReplicaCount is not specified. This property is updatable.
  final pulumi.Input<int?>? replicaCount,

  /// Optional parameter which specifies the mode to be used for replication. This property is not updatable.
  final pulumi.Input<String?>? replicationMode,

  /// The source script from which the Script Version is going to be created.
  required final pulumi.Input<ScriptSourceResponse> source,

  /// Specifies the strategy to be used when selecting the storage account type. Cannot be specified along with storageAccountType, but can be overridden per region by specifying targetRegions[].storageAccountType. This property is not updatable.
  final pulumi.Input<String?>? storageAccountStrategy,

  /// Specifies the storage account type to be used to store the image. Cannot be specified along with storageAccountStrategy. This property is not updatable.
  final pulumi.Input<String?>? storageAccountType,

  /// The target extended locations where the Image Version is going to be replicated to. This property is updatable.
  final pulumi.Input<List<GalleryTargetExtendedLocationResponse>?>?
  targetExtendedLocations,

  /// The target regions where the Image Version is going to be replicated to. This property is updatable.
  final pulumi.Input<List<TargetRegionResponse>?>? targetRegions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endOfLifeDate': ?endOfLifeDate,
      'excludeFromLatest': ?excludeFromLatest,
      'publishedDate': publishedDate,
      'replicaCount': ?replicaCount,
      'replicationMode': ?replicationMode,
      'source':
          pulumi.Input.mapInputValue<
            ScriptSourceResponse,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'storageAccountStrategy': ?storageAccountStrategy,
      'storageAccountType': ?storageAccountType,
      'targetExtendedLocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<GalleryTargetExtendedLocationResponse>,
            List<Map<String, dynamic>>
          >(
            targetExtendedLocations,
            (value) =>
                pulumi.Input.encodeList<
                  GalleryTargetExtendedLocationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetRegions':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetRegionResponse>,
            List<Map<String, dynamic>>
          >(
            targetRegions,
            (value) =>
                pulumi.Input.encodeList<
                  TargetRegionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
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
      publishedDate: pulumi.decodeInput(
        map['publishedDate'],
        pulumi.decodeString,
      ),
      replicaCount: pulumi.decodeOptionalInput(
        map['replicaCount'],
        pulumi.decodeInt,
      ),
      replicationMode: pulumi.decodeOptionalInput(
        map['replicationMode'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeObjectInput(
        map['source'],
        ScriptSourceResponse.fromMap,
      ),
      storageAccountStrategy: pulumi.decodeOptionalInput(
        map['storageAccountStrategy'],
        pulumi.decodeString,
      ),
      storageAccountType: pulumi.decodeOptionalInput(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
      targetExtendedLocations: pulumi.decodeOptionalInput(
        map['targetExtendedLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          GalleryTargetExtendedLocationResponse.fromMap,
        ),
      ),
      targetRegions: pulumi.decodeOptionalInput(
        map['targetRegions'],
        (value) => pulumi.decodeObjectList(value, TargetRegionResponse.fromMap),
      ),
    );
  }
}

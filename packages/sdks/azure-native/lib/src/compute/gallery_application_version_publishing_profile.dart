// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_application_custom_action.dart';
import 'gallery_target_extended_location.dart';
import 'target_region.dart';
import 'user_artifact_manage.dart';
import 'user_artifact_settings.dart';
import 'user_artifact_source.dart';

/// The publishing profile of a gallery image version.
class const GalleryApplicationVersionPublishingProfile({
  /// Optional. Additional settings to pass to the vm-application-manager extension. For advanced use only.
  final pulumi.Input<Map<String, String>?>? advancedSettings,

  /// A list of custom actions that can be performed with this Gallery Application Version.
  final pulumi.Input<List<GalleryApplicationCustomAction>?>? customActions,

  /// Optional. Whether or not this application reports health.
  final pulumi.Input<bool?>? enableHealthCheck,

  /// The end of life date of the gallery image version. This property can be used for decommissioning purposes. This property is updatable.
  final pulumi.Input<String?>? endOfLifeDate,

  /// If set to true, Virtual Machines deployed from the latest version of the Image Definition won't use this Image Version.
  final pulumi.Input<bool?>? excludeFromLatest,
  final pulumi.Input<UserArtifactManage?>? manageActions,

  /// The number of replicas of the Image Version to be created per region. This property would take effect for a region when regionalReplicaCount is not specified. This property is updatable.
  final pulumi.Input<int?>? replicaCount,

  /// Optional parameter which specifies the mode to be used for replication. This property is not updatable.
  final pulumi.Input<dynamic>? replicationMode,

  /// Additional settings for the VM app that contains the target package and config file name when it is deployed to target VM or VM scale set.
  final pulumi.Input<UserArtifactSettings?>? settings,

  /// The source image from which the Image Version is going to be created.
  required final pulumi.Input<UserArtifactSource> source,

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
      'advancedSettings': ?advancedSettings,
      'customActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GalleryApplicationCustomAction>,
            List<Map<String, dynamic>>
          >(
            customActions,
            (value) =>
                pulumi.Input.encodeList<
                  GalleryApplicationCustomAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableHealthCheck': ?enableHealthCheck,
      'endOfLifeDate': ?endOfLifeDate,
      'excludeFromLatest': ?excludeFromLatest,
      'manageActions':
          ?pulumi.Input.mapOptionalInputValue<
            UserArtifactManage,
            Map<String, dynamic>
          >(manageActions, (value) => value.toMap()),
      'replicaCount': ?replicaCount,
      'replicationMode': ?replicationMode,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            UserArtifactSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'source':
          pulumi.Input.mapInputValue<UserArtifactSource, Map<String, dynamic>>(
            source,
            (value) => value.toMap(),
          ),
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
      advancedSettings: pulumi.decodeOptionalInput(
        map['advancedSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      customActions: pulumi.decodeOptionalInput(
        map['customActions'],
        (value) => pulumi.decodeObjectList(
          value,
          GalleryApplicationCustomAction.fromMap,
        ),
      ),
      enableHealthCheck: pulumi.decodeOptionalInput(
        map['enableHealthCheck'],
        pulumi.decodeBool,
      ),
      endOfLifeDate: pulumi.decodeOptionalInput(
        map['endOfLifeDate'],
        pulumi.decodeString,
      ),
      excludeFromLatest: pulumi.decodeOptionalInput(
        map['excludeFromLatest'],
        pulumi.decodeBool,
      ),
      manageActions: pulumi.decodeOptionalObjectInput(
        map['manageActions'],
        UserArtifactManage.fromMap,
      ),
      replicaCount: pulumi.decodeOptionalInput(
        map['replicaCount'],
        pulumi.decodeInt,
      ),
      replicationMode: pulumi.decodeOptionalInput(
        map['replicationMode'],
        (value) => value,
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        UserArtifactSettings.fromMap,
      ),
      source: pulumi.decodeObjectInput(
        map['source'],
        UserArtifactSource.fromMap,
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

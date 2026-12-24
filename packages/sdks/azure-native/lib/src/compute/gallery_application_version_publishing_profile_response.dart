// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_application_custom_action_response.dart';
import 'gallery_target_extended_location_response.dart';
import 'target_region_response.dart';
import 'user_artifact_manage_response.dart';
import 'user_artifact_settings_response.dart';
import 'user_artifact_source_response.dart';

/// The publishing profile of a gallery image version.
class const GalleryApplicationVersionPublishingProfileResponse({
  /// Optional. Additional settings to pass to the vm-application-manager extension. For advanced use only.
  final pulumi.Input<Map<String, String>?>? advancedSettings,

  /// A list of custom actions that can be performed with this Gallery Application Version.
  final pulumi.Input<List<GalleryApplicationCustomActionResponse>?>?
  customActions,

  /// Optional. Whether or not this application reports health.
  final pulumi.Input<bool?>? enableHealthCheck,

  /// The end of life date of the gallery image version. This property can be used for decommissioning purposes. This property is updatable.
  final pulumi.Input<String?>? endOfLifeDate,

  /// If set to true, Virtual Machines deployed from the latest version of the Image Definition won't use this Image Version.
  final pulumi.Input<bool?>? excludeFromLatest,
  final pulumi.Input<UserArtifactManageResponse?>? manageActions,

  /// The timestamp for when the gallery image version is published.
  required final pulumi.Input<String> publishedDate,

  /// The number of replicas of the Image Version to be created per region. This property would take effect for a region when regionalReplicaCount is not specified. This property is updatable.
  final pulumi.Input<int?>? replicaCount,

  /// Optional parameter which specifies the mode to be used for replication. This property is not updatable.
  final pulumi.Input<String?>? replicationMode,

  /// Additional settings for the VM app that contains the target package and config file name when it is deployed to target VM or VM scale set.
  final pulumi.Input<UserArtifactSettingsResponse?>? settings,

  /// The source image from which the Image Version is going to be created.
  required final pulumi.Input<UserArtifactSourceResponse> source,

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
      'advancedSettings': ?advancedSettings,
      'customActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GalleryApplicationCustomActionResponse>,
            List<Map<String, dynamic>>
          >(
            customActions,
            (value) =>
                pulumi.Input.encodeList<
                  GalleryApplicationCustomActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableHealthCheck': ?enableHealthCheck,
      'endOfLifeDate': ?endOfLifeDate,
      'excludeFromLatest': ?excludeFromLatest,
      'manageActions':
          ?pulumi.Input.mapOptionalInputValue<
            UserArtifactManageResponse,
            Map<String, dynamic>
          >(manageActions, (value) => value.toMap()),
      'publishedDate': publishedDate,
      'replicaCount': ?replicaCount,
      'replicationMode': ?replicationMode,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            UserArtifactSettingsResponse,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'source':
          pulumi.Input.mapInputValue<
            UserArtifactSourceResponse,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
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
      advancedSettings: pulumi.decodeOptionalInput(
        map['advancedSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      customActions: pulumi.decodeOptionalInput(
        map['customActions'],
        (value) => pulumi.decodeObjectList(
          value,
          GalleryApplicationCustomActionResponse.fromMap,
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
        UserArtifactManageResponse.fromMap,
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
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        UserArtifactSettingsResponse.fromMap,
      ),
      source: pulumi.decodeObjectInput(
        map['source'],
        UserArtifactSourceResponse.fromMap,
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

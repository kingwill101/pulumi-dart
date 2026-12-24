// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gallery_script_version_publishing_profile_response.dart';
import 'gallery_script_version_safety_profile_response.dart';
import 'replication_status_response.dart';

/// Describes the properties of a gallery script version.
class const GalleryScriptVersionPropertiesResponse({
  /// The provisioning state, which only appears in the response.
  required final pulumi.Input<String> provisioningState,

  /// The publishing profile of a gallery image version.
  required final pulumi.Input<GalleryScriptVersionPublishingProfileResponse>
  publishingProfile,

  /// This is the replication status of the gallery image version.
  required final pulumi.Input<ReplicationStatusResponse> replicationStatus,

  /// The safety profile of the Gallery Script Version.
  final pulumi.Input<GalleryScriptVersionSafetyProfileResponse?>? safetyProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'publishingProfile':
          pulumi.Input.mapInputValue<
            GalleryScriptVersionPublishingProfileResponse,
            Map<String, dynamic>
          >(publishingProfile, (value) => value.toMap()),
      'replicationStatus':
          pulumi.Input.mapInputValue<
            ReplicationStatusResponse,
            Map<String, dynamic>
          >(replicationStatus, (value) => value.toMap()),
      'safetyProfile':
          ?pulumi.Input.mapOptionalInputValue<
            GalleryScriptVersionSafetyProfileResponse,
            Map<String, dynamic>
          >(safetyProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publishingProfile: pulumi.decodeObjectInput(
        map['publishingProfile'],
        GalleryScriptVersionPublishingProfileResponse.fromMap,
      ),
      replicationStatus: pulumi.decodeObjectInput(
        map['replicationStatus'],
        ReplicationStatusResponse.fromMap,
      ),
      safetyProfile: pulumi.decodeOptionalObjectInput(
        map['safetyProfile'],
        GalleryScriptVersionSafetyProfileResponse.fromMap,
      ),
    );
  }
}

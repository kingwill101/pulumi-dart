// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'community_gallery_info_response.dart';
import 'sharing_profile_group_response.dart';

/// Profile for gallery sharing to subscription or tenant
class const SharingProfileResponse({
  /// Information of community gallery if current gallery is shared to community.
  final pulumi.Input<CommunityGalleryInfoResponse?>? communityGalleryInfo,

  /// A list of sharing profile groups.
  required final pulumi.Input<List<SharingProfileGroupResponse>> groups,

  /// This property allows you to specify the permission of sharing gallery. Possible values are: **Private,** **Groups,** **Community.**
  final pulumi.Input<String?>? permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communityGalleryInfo':
          ?pulumi.Input.mapOptionalInputValue<
            CommunityGalleryInfoResponse,
            Map<String, dynamic>
          >(communityGalleryInfo, (value) => value.toMap()),
      'groups':
          pulumi.Input.mapInputValue<
            List<SharingProfileGroupResponse>,
            List<Map<String, dynamic>>
          >(
            groups,
            (value) =>
                pulumi.Input.encodeList<
                  SharingProfileGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'permissions': ?permissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communityGalleryInfo: pulumi.decodeOptionalObjectInput(
        map['communityGalleryInfo'],
        CommunityGalleryInfoResponse.fromMap,
      ),
      groups: pulumi.decodeInput(
        map['groups'],
        (value) =>
            pulumi.decodeObjectList(value, SharingProfileGroupResponse.fromMap),
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        pulumi.decodeString,
      ),
    );
  }
}

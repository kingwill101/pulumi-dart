// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'community_gallery_info.dart';

/// Profile for gallery sharing to subscription or tenant
class const SharingProfile({
  /// Information of community gallery if current gallery is shared to community.
  final pulumi.Input<CommunityGalleryInfo?>? communityGalleryInfo,

  /// This property allows you to specify the permission of sharing gallery. Possible values are: **Private,** **Groups,** **Community.**
  final pulumi.Input<dynamic>? permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communityGalleryInfo':
          ?pulumi.Input.mapOptionalInputValue<
            CommunityGalleryInfo,
            Map<String, dynamic>
          >(communityGalleryInfo, (value) => value.toMap()),
      'permissions': ?permissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communityGalleryInfo: pulumi.decodeOptionalObjectInput(
        map['communityGalleryInfo'],
        CommunityGalleryInfo.fromMap,
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => value,
      ),
    );
  }
}

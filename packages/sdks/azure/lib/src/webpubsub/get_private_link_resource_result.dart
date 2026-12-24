// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_private_link_resource_shared_private_link_resource_type.dart';

/// Result data returned by getPrivateLinkResource.
class const GetPrivateLinkResourceResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `sharedPrivateLinkResourceTypes` block as defined below.
  final List<GetPrivateLinkResourceSharedPrivateLinkResourceType>?
  sharedPrivateLinkResourceTypes,
  final String? webPubsubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'sharedPrivateLinkResourceTypes':
          ?switch (sharedPrivateLinkResourceTypes) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetPrivateLinkResourceSharedPrivateLinkResourceType,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'webPubsubId': ?webPubsubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      sharedPrivateLinkResourceTypes: pulumi.decodeOptional(
        map['sharedPrivateLinkResourceTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPrivateLinkResourceSharedPrivateLinkResourceType.fromMap,
        ),
      ),
      webPubsubId: pulumi.decodeOptional(
        map['webPubsubId'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVpcIpamPoolSourceResource({
  /// ID of the resource.
  required final pulumi.Input<String> resourceId,

  /// Owner of the resource.
  required final pulumi.Input<String> resourceOwner,

  /// Region where the resource exists. Must match the `locale` of the parent IPAM Pool.
  required final pulumi.Input<String> resourceRegion,

  /// Type of the resource. (`vpc`)
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceId': resourceId,
      'resourceOwner': resourceOwner,
      'resourceRegion': resourceRegion,
      'resourceType': resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      resourceOwner: pulumi.decodeInput(
        map['resourceOwner'],
        pulumi.decodeString,
      ),
      resourceRegion: pulumi.decodeInput(
        map['resourceRegion'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IP Extended Community Id list properties.
class const IpExtendedCommunityIdListResponse({
  /// List of IP Extended Community resource IDs.
  final pulumi.Input<List<String>?>? ipExtendedCommunityIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipExtendedCommunityIds': ?ipExtendedCommunityIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipExtendedCommunityIds: pulumi.decodeOptionalInput(
        map['ipExtendedCommunityIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

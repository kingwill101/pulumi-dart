// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IP Community ID list properties.
class const IpCommunityIdListResponse({
  /// List of IP Community resource IDs.
  final pulumi.Input<List<String>?>? ipCommunityIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipCommunityIds': ?ipCommunityIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipCommunityIds: pulumi.decodeOptionalInput(
        map['ipCommunityIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

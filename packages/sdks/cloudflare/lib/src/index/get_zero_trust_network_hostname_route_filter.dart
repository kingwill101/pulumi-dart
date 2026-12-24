// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustNetworkHostnameRouteFilter({
  /// If set, only list hostname routes with the given comment.
  final pulumi.Input<String?>? comment,

  /// If provided, include only resources that were created (and not deleted) before this time. URL encoded.
  final pulumi.Input<String?>? existedAt,

  /// If set, only list hostname routes that contain a substring of the given value, the filter is case-insensitive.
  final pulumi.Input<String?>? hostname,

  /// The hostname route ID.
  final pulumi.Input<String?>? id,

  /// If `true`, only return deleted hostname routes. If `false`, exclude deleted hostname routes.
  required final pulumi.Input<bool> isDeleted,

  /// If set, only list hostname routes that point to a specific tunnel.
  final pulumi.Input<String?>? tunnelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'existedAt': ?existedAt,
      'hostname': ?hostname,
      'id': ?id,
      'isDeleted': isDeleted,
      'tunnelId': ?tunnelId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      existedAt: pulumi.decodeOptionalInput(
        map['existedAt'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isDeleted: pulumi.decodeInput(map['isDeleted'], pulumi.decodeBool),
      tunnelId: pulumi.decodeOptionalInput(
        map['tunnelId'],
        pulumi.decodeString,
      ),
    );
  }
}

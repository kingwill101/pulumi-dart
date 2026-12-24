// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getConnections.
class const GetConnectionsResult({
  final String? deviceId,
  final String? globalNetworkId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// IDs of the connections.
  final List<String>? ids,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceId': ?deviceId,
      'globalNetworkId': ?globalNetworkId,
      'id': ?id,
      'ids': ?ids,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceId: pulumi.decodeOptional(map['deviceId'], pulumi.decodeString),
      globalNetworkId: pulumi.decodeOptional(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ids: pulumi.decodeOptional(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

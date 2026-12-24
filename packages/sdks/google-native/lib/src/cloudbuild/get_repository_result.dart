// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRepository.
class const GetRepositoryResult({
  /// Allows clients to store small amounts of arbitrary data.
  final Map<String, String>? annotations,

  /// Server assigned timestamp for when the connection was created.
  final String? createTime,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  final String? etag,

  /// Immutable. Resource name of the repository, in the format `projects/*/locations/*/connections/*/repositories/*`.
  final String? name,

  /// Git Clone HTTPS URI.
  final String? remoteUri,

  /// Server assigned timestamp for when the connection was updated.
  final String? updateTime,

  /// External ID of the webhook created for the repository.
  final String? webhookId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'createTime': ?createTime,
      'etag': ?etag,
      'name': ?name,
      'remoteUri': ?remoteUri,
      'updateTime': ?updateTime,
      'webhookId': ?webhookId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      remoteUri: pulumi.decodeOptional(map['remoteUri'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      webhookId: pulumi.decodeOptional(map['webhookId'], pulumi.decodeString),
    );
  }
}

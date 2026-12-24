// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRedisLinkedServer.
class const GetRedisLinkedServerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource ID.
  final String? id,

  /// Fully qualified resourceId of the linked redis cache.
  final String? linkedRedisCacheId,

  /// Location of the linked redis cache.
  final String? linkedRedisCacheLocation,

  /// Resource name.
  final String? name,

  /// Terminal state of the link between primary and secondary redis cache.
  final String? provisioningState,

  /// Role of the linked server.
  final String? serverRole,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'linkedRedisCacheId': ?linkedRedisCacheId,
      'linkedRedisCacheLocation': ?linkedRedisCacheLocation,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'serverRole': ?serverRole,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      linkedRedisCacheId: pulumi.decodeOptional(
        map['linkedRedisCacheId'],
        pulumi.decodeString,
      ),
      linkedRedisCacheLocation: pulumi.decodeOptional(
        map['linkedRedisCacheLocation'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serverRole: pulumi.decodeOptional(map['serverRole'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

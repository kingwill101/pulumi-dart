// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_spring_cloud_app_redis_association_spring_cloud_app_redis_association_args_doc}
/// The set of arguments for SpringCloudAppRedisAssociation.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_app_redis_association_spring_cloud_app_redis_association_args_doc}
class const SpringCloudAppRedisAssociationArgs({
  /// Specifies the name of the Spring Cloud Application Association. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the Redis Cache access key.
  required final pulumi.Input<String> redisAccessKey,

  /// Specifies the Redis Cache resource ID. Changing this forces a new resource to be created.
  required final pulumi.Input<String> redisCacheId,

  /// Specifies the Spring Cloud Application resource ID in which the Association is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> springCloudAppId,

  /// Should SSL be used when connecting to Redis? Defaults to `true`.
  final pulumi.Input<bool?>? sslEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'redisAccessKey': redisAccessKey,
      'redisCacheId': redisCacheId,
      'springCloudAppId': springCloudAppId,
      'sslEnabled': ?sslEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      redisAccessKey: pulumi.decodeInput(
        map['redisAccessKey'],
        pulumi.decodeString,
      ),
      redisCacheId: pulumi.decodeInput(
        map['redisCacheId'],
        pulumi.decodeString,
      ),
      springCloudAppId: pulumi.decodeInput(
        map['springCloudAppId'],
        pulumi.decodeString,
      ),
      sslEnabled: pulumi.decodeOptionalInput(
        map['sslEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}

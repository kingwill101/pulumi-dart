// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_cache_args_doc}
/// The set of arguments for Cache.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_cache_args_doc}
class const CacheArgs({
  /// Identifier of the Cache entity. Cache identifier (should be either 'default' or valid Azure region identifier).
  final pulumi.Input<String?>? cacheId,

  /// Runtime connection string to cache
  required final pulumi.Input<String> connectionString,

  /// Cache description
  final pulumi.Input<String?>? description,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Original uri of entity in external system cache points to
  final pulumi.Input<String?>? resourceId,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Location identifier to use cache from (should be either 'default' or valid Azure region identifier)
  required final pulumi.Input<String> useFromLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheId': ?cacheId,
      'connectionString': connectionString,
      'description': ?description,
      'resourceGroupName': resourceGroupName,
      'resourceId': ?resourceId,
      'serviceName': serviceName,
      'useFromLocation': useFromLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheId: pulumi.decodeOptionalInput(map['cacheId'], pulumi.decodeString),
      connectionString: pulumi.decodeInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      useFromLocation: pulumi.decodeInput(
        map['useFromLocation'],
        pulumi.decodeString,
      ),
    );
  }
}

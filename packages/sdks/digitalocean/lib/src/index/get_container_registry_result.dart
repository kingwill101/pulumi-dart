// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getContainerRegistry.
class const GetContainerRegistryResult({
  /// The date and time when the registry was created
  final String? createdAt,

  /// The URL endpoint of the container registry. Ex: `registry.digitalocean.com/my_registry`
  final String? endpoint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The name of the container registry
  final String? name,

  /// The slug identifier for the  region
  final String? region,

  /// The domain of the container registry. Ex: `registry.digitalocean.com`
  final String? serverUrl,

  /// The amount of storage used in the registry in bytes.
  final int? storageUsageBytes,

  /// The slug identifier for the subscription tier
  final String? subscriptionTierSlug,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'endpoint': ?endpoint,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'serverUrl': ?serverUrl,
      'storageUsageBytes': ?storageUsageBytes,
      'subscriptionTierSlug': ?subscriptionTierSlug,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      serverUrl: pulumi.decodeOptional(map['serverUrl'], pulumi.decodeString),
      storageUsageBytes: pulumi.decodeOptional(
        map['storageUsageBytes'],
        pulumi.decodeInt,
      ),
      subscriptionTierSlug: pulumi.decodeOptional(
        map['subscriptionTierSlug'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getContainerRegistries.
class const GetContainerRegistriesResult({
  final String? createdAt,
  final String? endpoint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? region,
  final String? serverUrl,
  final int? storageUsageBytes,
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

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ContainerRegistry resources.
class const ContainerRegistryState({
  /// The date and time when the registry was created
  final pulumi.Input<String?>? createdAt,

  /// The URL endpoint of the container registry. Ex: `registry.digitalocean.com/my_registry`
  final pulumi.Input<String?>? endpoint,

  /// The name of the container_registry
  final pulumi.Input<String?>? name,

  /// The slug identifier of for region where registry data will be stored. When not provided, a region will be selected automatically.
  final pulumi.Input<String?>? region,

  /// The domain of the container registry. Ex: `registry.digitalocean.com`
  final pulumi.Input<String?>? serverUrl,

  /// The amount of storage used in the registry in bytes.
  final pulumi.Input<int?>? storageUsageBytes,

  /// The slug identifier for the subscription tier to use (`starter`, `basic`, or `professional`)
  final pulumi.Input<String?>? subscriptionTierSlug,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'endpoint': ?endpoint,
      'name': ?name,
      'region': ?region,
      'serverUrl': ?serverUrl,
      'storageUsageBytes': ?storageUsageBytes,
      'subscriptionTierSlug': ?subscriptionTierSlug,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serverUrl: pulumi.decodeOptionalInput(
        map['serverUrl'],
        pulumi.decodeString,
      ),
      storageUsageBytes: pulumi.decodeOptionalInput(
        map['storageUsageBytes'],
        pulumi.decodeInt,
      ),
      subscriptionTierSlug: pulumi.decodeOptionalInput(
        map['subscriptionTierSlug'],
        pulumi.decodeString,
      ),
    );
  }
}

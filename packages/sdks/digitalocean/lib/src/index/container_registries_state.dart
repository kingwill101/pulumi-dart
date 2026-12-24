// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ContainerRegistries resources.
class const ContainerRegistriesState({
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<String?>? endpoint,
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? region,
  final pulumi.Input<String?>? serverUrl,
  final pulumi.Input<int?>? storageUsageBytes,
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

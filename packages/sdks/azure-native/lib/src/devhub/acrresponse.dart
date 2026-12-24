// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information on the azure container registry
class const ACRResponse({
  /// ACR registry
  final pulumi.Input<String?>? acrRegistryName,

  /// ACR repository
  final pulumi.Input<String?>? acrRepositoryName,

  /// ACR resource group
  final pulumi.Input<String?>? acrResourceGroup,

  /// ACR subscription id
  final pulumi.Input<String?>? acrSubscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acrRegistryName': ?acrRegistryName,
      'acrRepositoryName': ?acrRepositoryName,
      'acrResourceGroup': ?acrResourceGroup,
      'acrSubscriptionId': ?acrSubscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acrRegistryName: pulumi.decodeOptionalInput(
        map['acrRegistryName'],
        pulumi.decodeString,
      ),
      acrRepositoryName: pulumi.decodeOptionalInput(
        map['acrRepositoryName'],
        pulumi.decodeString,
      ),
      acrResourceGroup: pulumi.decodeOptionalInput(
        map['acrResourceGroup'],
        pulumi.decodeString,
      ),
      acrSubscriptionId: pulumi.decodeOptionalInput(
        map['acrSubscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}

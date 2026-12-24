// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about a Provider. A Provider is an entity that offers Targets to run Azure Quantum Jobs.
class const ProviderResponse({
  /// The provider's marketplace application display name.
  final pulumi.Input<String?>? applicationName,

  /// A Uri identifying the specific instance of this provider.
  final pulumi.Input<String?>? instanceUri,

  /// Unique id of this provider.
  final pulumi.Input<String?>? providerId,

  /// The sku associated with pricing information for this provider.
  final pulumi.Input<String?>? providerSku,

  /// Provisioning status field
  final pulumi.Input<String?>? provisioningState,

  /// Id to track resource usage for the provider.
  final pulumi.Input<String?>? resourceUsageId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': ?applicationName,
      'instanceUri': ?instanceUri,
      'providerId': ?providerId,
      'providerSku': ?providerSku,
      'provisioningState': ?provisioningState,
      'resourceUsageId': ?resourceUsageId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeOptionalInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      instanceUri: pulumi.decodeOptionalInput(
        map['instanceUri'],
        pulumi.decodeString,
      ),
      providerId: pulumi.decodeOptionalInput(
        map['providerId'],
        pulumi.decodeString,
      ),
      providerSku: pulumi.decodeOptionalInput(
        map['providerSku'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceUsageId: pulumi.decodeOptionalInput(
        map['resourceUsageId'],
        pulumi.decodeString,
      ),
    );
  }
}

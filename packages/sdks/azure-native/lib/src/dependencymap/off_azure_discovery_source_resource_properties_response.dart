// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// OffAzure discovery source resource properties
class const OffAzureDiscoverySourceResourcePropertiesResponse({
  /// Provisioning state of Discovery Source resource.
  required final pulumi.Input<String> provisioningState,

  /// Source ArmId of Discovery Source resource
  required final pulumi.Input<String> sourceId,

  /// Source type of the discoverySource
  /// Expected value is 'OffAzure'.
  required final pulumi.Input<String> sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'sourceId': sourceId,
      'sourceType': sourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceId: pulumi.decodeInput(map['sourceId'], pulumi.decodeString),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
    );
  }
}

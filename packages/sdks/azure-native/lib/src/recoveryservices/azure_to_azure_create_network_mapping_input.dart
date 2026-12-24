// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Create network mappings input properties/behavior specific to Azure to Azure Network mapping.
class const AzureToAzureCreateNetworkMappingInput({
  /// The instance type.
  /// Expected value is 'AzureToAzure'.
  required final pulumi.Input<String> instanceType,

  /// The primary azure vnet Id.
  required final pulumi.Input<String> primaryNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceType': instanceType,
      'primaryNetworkId': primaryNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      primaryNetworkId: pulumi.decodeInput(
        map['primaryNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}

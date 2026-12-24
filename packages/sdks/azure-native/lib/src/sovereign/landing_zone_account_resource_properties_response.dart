// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of landing zone account resource type.
class const LandingZoneAccountResourcePropertiesResponse({
  /// The state that reflects the current stage in the creation, updating, or deletion process of the landing zone account.
  required final pulumi.Input<String> provisioningState,

  /// The storage account that will host the generated infrastructure as code (IaC) for a landing zone deployment.
  required final pulumi.Input<String> storageAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'storageAccount': storageAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      storageAccount: pulumi.decodeInput(
        map['storageAccount'],
        pulumi.decodeString,
      ),
    );
  }
}

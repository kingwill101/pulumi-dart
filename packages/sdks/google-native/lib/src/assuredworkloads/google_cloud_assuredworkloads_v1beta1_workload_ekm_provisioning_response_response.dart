// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// External key management systems(EKM) Provisioning response
class const GoogleCloudAssuredworkloadsV1beta1WorkloadEkmProvisioningResponseResponse({
  /// Indicates Ekm provisioning error if any.
  required final pulumi.Input<String> ekmProvisioningErrorDomain,

  /// Detailed error message if Ekm provisioning fails
  required final pulumi.Input<String> ekmProvisioningErrorMapping,

  /// Indicates Ekm enrollment Provisioning of a given workload.
  required final pulumi.Input<String> ekmProvisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ekmProvisioningErrorDomain': ekmProvisioningErrorDomain,
      'ekmProvisioningErrorMapping': ekmProvisioningErrorMapping,
      'ekmProvisioningState': ekmProvisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ekmProvisioningErrorDomain: pulumi.decodeInput(
        map['ekmProvisioningErrorDomain'],
        pulumi.decodeString,
      ),
      ekmProvisioningErrorMapping: pulumi.decodeInput(
        map['ekmProvisioningErrorMapping'],
        pulumi.decodeString,
      ),
      ekmProvisioningState: pulumi.decodeInput(
        map['ekmProvisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the delegation.
class const DelegationPropertiesResponse({
  /// The current provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// The service name to which the NVA is delegated.
  final pulumi.Input<String?>? serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'serviceName': ?serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
    );
  }
}

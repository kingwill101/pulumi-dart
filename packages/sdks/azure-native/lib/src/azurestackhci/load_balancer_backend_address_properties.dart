// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipconfiguration_arm_reference.dart';

/// LoadBalancer Backend Address properties
class const LoadBalancerBackendAddressProperties({
  /// admin state - if set to false, the address is removed from the pool
  final pulumi.Input<dynamic>? adminState,

  /// Nic Based backend-ip association
  final pulumi.Input<IPConfigurationArmReference?>?
  networkInterfaceIPConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminState': ?adminState,
      'networkInterfaceIPConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IPConfigurationArmReference,
            Map<String, dynamic>
          >(networkInterfaceIPConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminState: pulumi.decodeOptionalInput(
        map['adminState'],
        (value) => value,
      ),
      networkInterfaceIPConfiguration: pulumi.decodeOptionalObjectInput(
        map['networkInterfaceIPConfiguration'],
        IPConfigurationArmReference.fromMap,
      ),
    );
  }
}

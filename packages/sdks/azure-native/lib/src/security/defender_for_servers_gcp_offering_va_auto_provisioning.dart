// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_for_servers_gcp_offering_va_auto_provisioning_configuration.dart';

/// The Vulnerability Assessment autoprovisioning configuration
class const DefenderForServersGcpOfferingVaAutoProvisioning({
  /// configuration for Vulnerability Assessment autoprovisioning
  final pulumi.Input<
    DefenderForServersGcpOfferingVaAutoProvisioningConfiguration?
  >?
  configuration,

  /// Is Vulnerability Assessment auto provisioning enabled
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersGcpOfferingVaAutoProvisioningConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'enabled': ?enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        DefenderForServersGcpOfferingVaAutoProvisioningConfiguration.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}

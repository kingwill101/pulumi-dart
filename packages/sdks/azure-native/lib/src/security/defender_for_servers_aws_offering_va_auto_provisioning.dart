// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_for_servers_aws_offering_va_auto_provisioning_configuration.dart';

/// The Vulnerability Assessment autoprovisioning configuration
class const DefenderForServersAwsOfferingVaAutoProvisioning({
  /// configuration for Vulnerability Assessment autoprovisioning
  final pulumi.Input<
    DefenderForServersAwsOfferingVaAutoProvisioningConfiguration?
  >?
  configuration,

  /// Is Vulnerability Assessment auto provisioning enabled
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersAwsOfferingVaAutoProvisioningConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'enabled': ?enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        DefenderForServersAwsOfferingVaAutoProvisioningConfiguration.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}

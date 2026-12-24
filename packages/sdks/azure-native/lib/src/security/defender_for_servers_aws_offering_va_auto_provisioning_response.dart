// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_for_servers_aws_offering_va_auto_provisioning_configuration_response.dart';

/// The Vulnerability Assessment autoprovisioning configuration
class const DefenderForServersAwsOfferingVaAutoProvisioningResponse({
  /// configuration for Vulnerability Assessment autoprovisioning
  final pulumi.Input<
    DefenderForServersAwsOfferingVaAutoProvisioningConfigurationResponse?
  >?
  configuration,

  /// Is Vulnerability Assessment auto provisioning enabled
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersAwsOfferingVaAutoProvisioningConfigurationResponse,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'enabled': ?enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        DefenderForServersAwsOfferingVaAutoProvisioningConfigurationResponse
            .fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}

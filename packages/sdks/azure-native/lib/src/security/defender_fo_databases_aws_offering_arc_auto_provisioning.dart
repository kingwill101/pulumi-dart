// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arc_auto_provisioning_configuration.dart';

/// The ARC autoprovisioning configuration
class const DefenderFoDatabasesAwsOfferingArcAutoProvisioning({
  /// The cloud role ARN in AWS for this feature
  final pulumi.Input<String?>? cloudRoleArn,

  /// Configuration for servers Arc auto provisioning for a given environment
  final pulumi.Input<ArcAutoProvisioningConfiguration?>? configuration,

  /// Is arc auto provisioning enabled
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudRoleArn': ?cloudRoleArn,
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            ArcAutoProvisioningConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'enabled': ?enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRoleArn: pulumi.decodeOptionalInput(
        map['cloudRoleArn'],
        pulumi.decodeString,
      ),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        ArcAutoProvisioningConfiguration.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}

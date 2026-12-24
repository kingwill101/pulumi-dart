// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vm_scanners_base_configuration_response.dart';

/// The Microsoft Defender for Container K8s VM host scanning configuration
class const DefenderForContainersAwsOfferingVmScannersResponse({
  /// The cloud role ARN in AWS for this feature
  final pulumi.Input<String?>? cloudRoleArn,

  /// Configuration for VM scanning
  final pulumi.Input<VmScannersBaseConfigurationResponse?>? configuration,

  /// Is VM scanning enabled
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudRoleArn': ?cloudRoleArn,
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            VmScannersBaseConfigurationResponse,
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
        VmScannersBaseConfigurationResponse.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}

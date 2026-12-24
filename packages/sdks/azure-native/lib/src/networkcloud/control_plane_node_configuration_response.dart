// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'administrator_configuration_response.dart';

class const ControlPlaneNodeConfigurationResponse({
  /// The administrator credentials to be used for the nodes in the control plane.
  final pulumi.Input<AdministratorConfigurationResponse?>?
  administratorConfiguration,

  /// The list of availability zones of the Network Cloud cluster to be used for the provisioning of nodes in the control plane. If not specified, all availability zones will be used.
  final pulumi.Input<List<String>?>? availabilityZones,

  /// The number of virtual machines that use this configuration.
  required final pulumi.Input<double> count,

  /// The name of the VM SKU supplied during creation.
  required final pulumi.Input<String> vmSkuName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AdministratorConfigurationResponse,
            Map<String, dynamic>
          >(administratorConfiguration, (value) => value.toMap()),
      'availabilityZones': ?availabilityZones,
      'count': count,
      'vmSkuName': vmSkuName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorConfiguration: pulumi.decodeOptionalObjectInput(
        map['administratorConfiguration'],
        AdministratorConfigurationResponse.fromMap,
      ),
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      count: pulumi.decodeInput(map['count'], pulumi.decodeNumber),
      vmSkuName: pulumi.decodeInput(map['vmSkuName'], pulumi.decodeString),
    );
  }
}

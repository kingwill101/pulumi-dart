// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_machine_configuration_data_response.dart';
import 'storage_appliance_configuration_data_response.dart';

class const RackDefinitionResponse({
  /// The zone name used for this rack when created. Availability zones are used for workload placement.
  final pulumi.Input<String?>? availabilityZone,

  /// The unordered list of bare metal machine configuration.
  final pulumi.Input<List<BareMetalMachineConfigurationDataResponse>?>?
  bareMetalMachineConfigurationData,

  /// The resource ID of the network rack that matches this rack definition.
  required final pulumi.Input<String> networkRackId,

  /// The free-form description of the rack's location.
  final pulumi.Input<String?>? rackLocation,

  /// The unique identifier for the rack within Network Cloud cluster. An alternate unique alphanumeric value other than a serial number may be provided if desired.
  required final pulumi.Input<String> rackSerialNumber,

  /// The resource ID of the sku for the rack being added.
  required final pulumi.Input<String> rackSkuId,

  /// The list of storage appliance configuration data for this rack.
  final pulumi.Input<List<StorageApplianceConfigurationDataResponse>?>?
  storageApplianceConfigurationData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'bareMetalMachineConfigurationData':
          ?pulumi.Input.mapOptionalInputValue<
            List<BareMetalMachineConfigurationDataResponse>,
            List<Map<String, dynamic>>
          >(
            bareMetalMachineConfigurationData,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalMachineConfigurationDataResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkRackId': networkRackId,
      'rackLocation': ?rackLocation,
      'rackSerialNumber': rackSerialNumber,
      'rackSkuId': rackSkuId,
      'storageApplianceConfigurationData':
          ?pulumi.Input.mapOptionalInputValue<
            List<StorageApplianceConfigurationDataResponse>,
            List<Map<String, dynamic>>
          >(
            storageApplianceConfigurationData,
            (value) =>
                pulumi.Input.encodeList<
                  StorageApplianceConfigurationDataResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      bareMetalMachineConfigurationData: pulumi.decodeOptionalInput(
        map['bareMetalMachineConfigurationData'],
        (value) => pulumi.decodeObjectList(
          value,
          BareMetalMachineConfigurationDataResponse.fromMap,
        ),
      ),
      networkRackId: pulumi.decodeInput(
        map['networkRackId'],
        pulumi.decodeString,
      ),
      rackLocation: pulumi.decodeOptionalInput(
        map['rackLocation'],
        pulumi.decodeString,
      ),
      rackSerialNumber: pulumi.decodeInput(
        map['rackSerialNumber'],
        pulumi.decodeString,
      ),
      rackSkuId: pulumi.decodeInput(map['rackSkuId'], pulumi.decodeString),
      storageApplianceConfigurationData: pulumi.decodeOptionalInput(
        map['storageApplianceConfigurationData'],
        (value) => pulumi.decodeObjectList(
          value,
          StorageApplianceConfigurationDataResponse.fromMap,
        ),
      ),
    );
  }
}

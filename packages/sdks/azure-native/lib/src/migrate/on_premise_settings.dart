// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_settings.dart';
import 'facility_settings.dart';
import 'labor_settings.dart';
import 'management_settings.dart';
import 'network_settings.dart';
import 'security_settings.dart';
import 'storage_settings.dart';

/// On-premise settings.
class const OnPremiseSettings({
  /// Compute settings.
  required final pulumi.Input<ComputeSettings> computeSettings,

  /// Facility settings.
  required final pulumi.Input<FacilitySettings> facilitySettings,

  /// Labour settings.
  required final pulumi.Input<LaborSettings> laborSettings,

  /// Management settings.
  final pulumi.Input<ManagementSettings?>? managementSettings,

  /// Network settings.
  required final pulumi.Input<NetworkSettings> networkSettings,

  /// Security settings.
  required final pulumi.Input<SecuritySettings> securitySettings,

  /// Storage settings.
  required final pulumi.Input<StorageSettings> storageSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeSettings':
          pulumi.Input.mapInputValue<ComputeSettings, Map<String, dynamic>>(
            computeSettings,
            (value) => value.toMap(),
          ),
      'facilitySettings':
          pulumi.Input.mapInputValue<FacilitySettings, Map<String, dynamic>>(
            facilitySettings,
            (value) => value.toMap(),
          ),
      'laborSettings':
          pulumi.Input.mapInputValue<LaborSettings, Map<String, dynamic>>(
            laborSettings,
            (value) => value.toMap(),
          ),
      'managementSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementSettings,
            Map<String, dynamic>
          >(managementSettings, (value) => value.toMap()),
      'networkSettings':
          pulumi.Input.mapInputValue<NetworkSettings, Map<String, dynamic>>(
            networkSettings,
            (value) => value.toMap(),
          ),
      'securitySettings':
          pulumi.Input.mapInputValue<SecuritySettings, Map<String, dynamic>>(
            securitySettings,
            (value) => value.toMap(),
          ),
      'storageSettings':
          pulumi.Input.mapInputValue<StorageSettings, Map<String, dynamic>>(
            storageSettings,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeSettings: pulumi.decodeObjectInput(
        map['computeSettings'],
        ComputeSettings.fromMap,
      ),
      facilitySettings: pulumi.decodeObjectInput(
        map['facilitySettings'],
        FacilitySettings.fromMap,
      ),
      laborSettings: pulumi.decodeObjectInput(
        map['laborSettings'],
        LaborSettings.fromMap,
      ),
      managementSettings: pulumi.decodeOptionalObjectInput(
        map['managementSettings'],
        ManagementSettings.fromMap,
      ),
      networkSettings: pulumi.decodeObjectInput(
        map['networkSettings'],
        NetworkSettings.fromMap,
      ),
      securitySettings: pulumi.decodeObjectInput(
        map['securitySettings'],
        SecuritySettings.fromMap,
      ),
      storageSettings: pulumi.decodeObjectInput(
        map['storageSettings'],
        StorageSettings.fromMap,
      ),
    );
  }
}

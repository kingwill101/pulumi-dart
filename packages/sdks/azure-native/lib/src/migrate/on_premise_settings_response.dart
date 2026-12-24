// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_settings_response.dart';
import 'facility_settings_response.dart';
import 'labor_settings_response.dart';
import 'management_settings_response.dart';
import 'network_settings_response.dart';
import 'security_settings_response.dart';
import 'storage_settings_response.dart';

/// On-premise settings.
class const OnPremiseSettingsResponse({
  /// Compute settings.
  required final pulumi.Input<ComputeSettingsResponse> computeSettings,

  /// Facility settings.
  required final pulumi.Input<FacilitySettingsResponse> facilitySettings,

  /// Labour settings.
  required final pulumi.Input<LaborSettingsResponse> laborSettings,

  /// Management settings.
  final pulumi.Input<ManagementSettingsResponse?>? managementSettings,

  /// Network settings.
  required final pulumi.Input<NetworkSettingsResponse> networkSettings,

  /// Security settings.
  required final pulumi.Input<SecuritySettingsResponse> securitySettings,

  /// Storage settings.
  required final pulumi.Input<StorageSettingsResponse> storageSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeSettings':
          pulumi.Input.mapInputValue<
            ComputeSettingsResponse,
            Map<String, dynamic>
          >(computeSettings, (value) => value.toMap()),
      'facilitySettings':
          pulumi.Input.mapInputValue<
            FacilitySettingsResponse,
            Map<String, dynamic>
          >(facilitySettings, (value) => value.toMap()),
      'laborSettings':
          pulumi.Input.mapInputValue<
            LaborSettingsResponse,
            Map<String, dynamic>
          >(laborSettings, (value) => value.toMap()),
      'managementSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementSettingsResponse,
            Map<String, dynamic>
          >(managementSettings, (value) => value.toMap()),
      'networkSettings':
          pulumi.Input.mapInputValue<
            NetworkSettingsResponse,
            Map<String, dynamic>
          >(networkSettings, (value) => value.toMap()),
      'securitySettings':
          pulumi.Input.mapInputValue<
            SecuritySettingsResponse,
            Map<String, dynamic>
          >(securitySettings, (value) => value.toMap()),
      'storageSettings':
          pulumi.Input.mapInputValue<
            StorageSettingsResponse,
            Map<String, dynamic>
          >(storageSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeSettings: pulumi.decodeObjectInput(
        map['computeSettings'],
        ComputeSettingsResponse.fromMap,
      ),
      facilitySettings: pulumi.decodeObjectInput(
        map['facilitySettings'],
        FacilitySettingsResponse.fromMap,
      ),
      laborSettings: pulumi.decodeObjectInput(
        map['laborSettings'],
        LaborSettingsResponse.fromMap,
      ),
      managementSettings: pulumi.decodeOptionalObjectInput(
        map['managementSettings'],
        ManagementSettingsResponse.fromMap,
      ),
      networkSettings: pulumi.decodeObjectInput(
        map['networkSettings'],
        NetworkSettingsResponse.fromMap,
      ),
      securitySettings: pulumi.decodeObjectInput(
        map['securitySettings'],
        SecuritySettingsResponse.fromMap,
      ),
      storageSettings: pulumi.decodeObjectInput(
        map['storageSettings'],
        StorageSettingsResponse.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_arc_settings_response.dart';
import 'azure_settings_response.dart';
import 'on_premise_settings_response.dart';

/// Business case settings.
class const SettingsResponse({
  /// Azure arc settings.
  final pulumi.Input<AzureArcSettingsResponse?>? azureArcSettings,

  /// Azure settings for a business case.
  required final pulumi.Input<AzureSettingsResponse> azureSettings,

  /// On-premise settings.
  final pulumi.Input<OnPremiseSettingsResponse?>? onPremiseSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureArcSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AzureArcSettingsResponse,
            Map<String, dynamic>
          >(azureArcSettings, (value) => value.toMap()),
      'azureSettings':
          pulumi.Input.mapInputValue<
            AzureSettingsResponse,
            Map<String, dynamic>
          >(azureSettings, (value) => value.toMap()),
      'onPremiseSettings':
          ?pulumi.Input.mapOptionalInputValue<
            OnPremiseSettingsResponse,
            Map<String, dynamic>
          >(onPremiseSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureArcSettings: pulumi.decodeOptionalObjectInput(
        map['azureArcSettings'],
        AzureArcSettingsResponse.fromMap,
      ),
      azureSettings: pulumi.decodeObjectInput(
        map['azureSettings'],
        AzureSettingsResponse.fromMap,
      ),
      onPremiseSettings: pulumi.decodeOptionalObjectInput(
        map['onPremiseSettings'],
        OnPremiseSettingsResponse.fromMap,
      ),
    );
  }
}

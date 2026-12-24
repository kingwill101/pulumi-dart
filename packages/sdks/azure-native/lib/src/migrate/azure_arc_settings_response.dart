// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_arc_management_settings_response.dart';

/// Azure arc settings for a business case.
class const AzureArcSettingsResponse({
  /// AzureArc state indicates whether to include azure arc related costs in on-premises or not.
  required final pulumi.Input<String> azureArcState,

  /// Gets Azure arc labour cost percentage.
  final pulumi.Input<double?>? laborCostPercentage,

  /// Management settings.
  final pulumi.Input<AzureArcManagementSettingsResponse?>? managementSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureArcState': azureArcState,
      'laborCostPercentage': ?laborCostPercentage,
      'managementSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AzureArcManagementSettingsResponse,
            Map<String, dynamic>
          >(managementSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureArcState: pulumi.decodeInput(
        map['azureArcState'],
        pulumi.decodeString,
      ),
      laborCostPercentage: pulumi.decodeOptionalInput(
        map['laborCostPercentage'],
        pulumi.decodeNumber,
      ),
      managementSettings: pulumi.decodeOptionalObjectInput(
        map['managementSettings'],
        AzureArcManagementSettingsResponse.fromMap,
      ),
    );
  }
}

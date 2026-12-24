// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_arc_settings.dart';
import 'azure_settings.dart';
import 'on_premise_settings.dart';

/// Business case settings.
class const Settings({
  /// Azure arc settings.
  final pulumi.Input<AzureArcSettings?>? azureArcSettings,

  /// Azure settings for a business case.
  required final pulumi.Input<AzureSettings> azureSettings,

  /// On-premise settings.
  final pulumi.Input<OnPremiseSettings?>? onPremiseSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureArcSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AzureArcSettings,
            Map<String, dynamic>
          >(azureArcSettings, (value) => value.toMap()),
      'azureSettings':
          pulumi.Input.mapInputValue<AzureSettings, Map<String, dynamic>>(
            azureSettings,
            (value) => value.toMap(),
          ),
      'onPremiseSettings':
          ?pulumi.Input.mapOptionalInputValue<
            OnPremiseSettings,
            Map<String, dynamic>
          >(onPremiseSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureArcSettings: pulumi.decodeOptionalObjectInput(
        map['azureArcSettings'],
        AzureArcSettings.fromMap,
      ),
      azureSettings: pulumi.decodeObjectInput(
        map['azureSettings'],
        AzureSettings.fromMap,
      ),
      onPremiseSettings: pulumi.decodeOptionalObjectInput(
        map['onPremiseSettings'],
        OnPremiseSettings.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aadauthentication_settings.dart';
import 'additional_features_server_configurations.dart';
import 'sql_connectivity_update_settings.dart';
import 'sql_storage_update_settings.dart';
import 'sql_workload_type_update_settings.dart';
import 'sqlinstance_settings.dart';

/// Set the connectivity, storage and workload settings.
class const ServerConfigurationsManagementSettings({
  /// Additional SQL feature settings.
  final pulumi.Input<AdditionalFeaturesServerConfigurations?>?
  additionalFeaturesServerConfigurations,

  /// Azure AD authentication Settings.
  final pulumi.Input<AADAuthenticationSettings?>? azureAdAuthenticationSettings,

  /// SQL connectivity type settings.
  final pulumi.Input<SqlConnectivityUpdateSettings?>?
  sqlConnectivityUpdateSettings,

  /// SQL Instance settings.
  final pulumi.Input<SQLInstanceSettings?>? sqlInstanceSettings,

  /// SQL storage update settings.
  final pulumi.Input<SqlStorageUpdateSettings?>? sqlStorageUpdateSettings,

  /// SQL workload type settings.
  final pulumi.Input<SqlWorkloadTypeUpdateSettings?>?
  sqlWorkloadTypeUpdateSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalFeaturesServerConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            AdditionalFeaturesServerConfigurations,
            Map<String, dynamic>
          >(additionalFeaturesServerConfigurations, (value) => value.toMap()),
      'azureAdAuthenticationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AADAuthenticationSettings,
            Map<String, dynamic>
          >(azureAdAuthenticationSettings, (value) => value.toMap()),
      'sqlConnectivityUpdateSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlConnectivityUpdateSettings,
            Map<String, dynamic>
          >(sqlConnectivityUpdateSettings, (value) => value.toMap()),
      'sqlInstanceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SQLInstanceSettings,
            Map<String, dynamic>
          >(sqlInstanceSettings, (value) => value.toMap()),
      'sqlStorageUpdateSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlStorageUpdateSettings,
            Map<String, dynamic>
          >(sqlStorageUpdateSettings, (value) => value.toMap()),
      'sqlWorkloadTypeUpdateSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlWorkloadTypeUpdateSettings,
            Map<String, dynamic>
          >(sqlWorkloadTypeUpdateSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalFeaturesServerConfigurations: pulumi.decodeOptionalObjectInput(
        map['additionalFeaturesServerConfigurations'],
        AdditionalFeaturesServerConfigurations.fromMap,
      ),
      azureAdAuthenticationSettings: pulumi.decodeOptionalObjectInput(
        map['azureAdAuthenticationSettings'],
        AADAuthenticationSettings.fromMap,
      ),
      sqlConnectivityUpdateSettings: pulumi.decodeOptionalObjectInput(
        map['sqlConnectivityUpdateSettings'],
        SqlConnectivityUpdateSettings.fromMap,
      ),
      sqlInstanceSettings: pulumi.decodeOptionalObjectInput(
        map['sqlInstanceSettings'],
        SQLInstanceSettings.fromMap,
      ),
      sqlStorageUpdateSettings: pulumi.decodeOptionalObjectInput(
        map['sqlStorageUpdateSettings'],
        SqlStorageUpdateSettings.fromMap,
      ),
      sqlWorkloadTypeUpdateSettings: pulumi.decodeOptionalObjectInput(
        map['sqlWorkloadTypeUpdateSettings'],
        SqlWorkloadTypeUpdateSettings.fromMap,
      ),
    );
  }
}

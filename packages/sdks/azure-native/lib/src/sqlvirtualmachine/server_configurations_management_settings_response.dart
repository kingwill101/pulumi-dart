// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aadauthentication_settings_response.dart';
import 'additional_features_server_configurations_response.dart';
import 'sql_connectivity_update_settings_response.dart';
import 'sql_storage_update_settings_response.dart';
import 'sql_workload_type_update_settings_response.dart';
import 'sqlinstance_settings_response.dart';

/// Set the connectivity, storage and workload settings.
class const ServerConfigurationsManagementSettingsResponse({
  /// Additional SQL feature settings.
  final pulumi.Input<AdditionalFeaturesServerConfigurationsResponse?>?
  additionalFeaturesServerConfigurations,

  /// Azure AD authentication Settings.
  final pulumi.Input<AADAuthenticationSettingsResponse?>?
  azureAdAuthenticationSettings,

  /// SQL connectivity type settings.
  final pulumi.Input<SqlConnectivityUpdateSettingsResponse?>?
  sqlConnectivityUpdateSettings,

  /// SQL Instance settings.
  final pulumi.Input<SQLInstanceSettingsResponse?>? sqlInstanceSettings,

  /// SQL storage update settings.
  final pulumi.Input<SqlStorageUpdateSettingsResponse?>?
  sqlStorageUpdateSettings,

  /// SQL workload type settings.
  final pulumi.Input<SqlWorkloadTypeUpdateSettingsResponse?>?
  sqlWorkloadTypeUpdateSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalFeaturesServerConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            AdditionalFeaturesServerConfigurationsResponse,
            Map<String, dynamic>
          >(additionalFeaturesServerConfigurations, (value) => value.toMap()),
      'azureAdAuthenticationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AADAuthenticationSettingsResponse,
            Map<String, dynamic>
          >(azureAdAuthenticationSettings, (value) => value.toMap()),
      'sqlConnectivityUpdateSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlConnectivityUpdateSettingsResponse,
            Map<String, dynamic>
          >(sqlConnectivityUpdateSettings, (value) => value.toMap()),
      'sqlInstanceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SQLInstanceSettingsResponse,
            Map<String, dynamic>
          >(sqlInstanceSettings, (value) => value.toMap()),
      'sqlStorageUpdateSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlStorageUpdateSettingsResponse,
            Map<String, dynamic>
          >(sqlStorageUpdateSettings, (value) => value.toMap()),
      'sqlWorkloadTypeUpdateSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlWorkloadTypeUpdateSettingsResponse,
            Map<String, dynamic>
          >(sqlWorkloadTypeUpdateSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalFeaturesServerConfigurations: pulumi.decodeOptionalObjectInput(
        map['additionalFeaturesServerConfigurations'],
        AdditionalFeaturesServerConfigurationsResponse.fromMap,
      ),
      azureAdAuthenticationSettings: pulumi.decodeOptionalObjectInput(
        map['azureAdAuthenticationSettings'],
        AADAuthenticationSettingsResponse.fromMap,
      ),
      sqlConnectivityUpdateSettings: pulumi.decodeOptionalObjectInput(
        map['sqlConnectivityUpdateSettings'],
        SqlConnectivityUpdateSettingsResponse.fromMap,
      ),
      sqlInstanceSettings: pulumi.decodeOptionalObjectInput(
        map['sqlInstanceSettings'],
        SQLInstanceSettingsResponse.fromMap,
      ),
      sqlStorageUpdateSettings: pulumi.decodeOptionalObjectInput(
        map['sqlStorageUpdateSettings'],
        SqlStorageUpdateSettingsResponse.fromMap,
      ),
      sqlWorkloadTypeUpdateSettings: pulumi.decodeOptionalObjectInput(
        map['sqlWorkloadTypeUpdateSettings'],
        SqlWorkloadTypeUpdateSettingsResponse.fromMap,
      ),
    );
  }
}

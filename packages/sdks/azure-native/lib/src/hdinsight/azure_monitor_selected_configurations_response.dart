// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_monitor_table_configuration_response.dart';

/// The selected configurations for azure monitor.
class const AzureMonitorSelectedConfigurationsResponse({
  /// The configuration version.
  final pulumi.Input<String?>? configurationVersion,

  /// The global configurations of selected configurations.
  final pulumi.Input<Map<String, String>?>? globalConfigurations,

  /// The table list.
  final pulumi.Input<List<AzureMonitorTableConfigurationResponse>?>? tableList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationVersion': ?configurationVersion,
      'globalConfigurations': ?globalConfigurations,
      'tableList':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureMonitorTableConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            tableList,
            (value) =>
                pulumi.Input.encodeList<
                  AzureMonitorTableConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationVersion: pulumi.decodeOptionalInput(
        map['configurationVersion'],
        pulumi.decodeString,
      ),
      globalConfigurations: pulumi.decodeOptionalInput(
        map['globalConfigurations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tableList: pulumi.decodeOptionalInput(
        map['tableList'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureMonitorTableConfigurationResponse.fromMap,
        ),
      ),
    );
  }
}

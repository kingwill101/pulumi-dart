// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscale_settings_response.dart';

class const CassandraKeyspaceGetPropertiesResponseOptions({
  /// Specifies the Autoscale settings.
  final pulumi.Input<AutoscaleSettingsResponse?>? autoscaleSettings,

  /// Value of the Cosmos DB resource throughput or autoscaleSettings. Use the ThroughputSetting resource when retrieving offer details.
  final pulumi.Input<int?>? throughput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscaleSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AutoscaleSettingsResponse,
            Map<String, dynamic>
          >(autoscaleSettings, (value) => value.toMap()),
      'throughput': ?throughput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscaleSettings: pulumi.decodeOptionalObjectInput(
        map['autoscaleSettings'],
        AutoscaleSettingsResponse.fromMap,
      ),
      throughput: pulumi.decodeOptionalInput(
        map['throughput'],
        pulumi.decodeInt,
      ),
    );
  }
}

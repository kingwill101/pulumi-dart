// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_component_config_enable_components_item.dart';

/// MonitoringComponentConfig is cluster monitoring component configuration.
class const MonitoringComponentConfig({
  /// Select components to collect metrics. An empty set would disable all monitoring.
  final pulumi.Input<List<MonitoringComponentConfigEnableComponentsItem>?>?
  enableComponents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableComponents':
          ?pulumi.Input.mapOptionalInputValue<
            List<MonitoringComponentConfigEnableComponentsItem>,
            List<String>
          >(
            enableComponents,
            (value) =>
                pulumi.Input.encodeList<
                  MonitoringComponentConfigEnableComponentsItem,
                  String
                >(value, (value) => value.wireValue),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableComponents: pulumi.decodeOptionalInput(
        map['enableComponents'],
        (value) => pulumi.decodeEnumList(
          value,
          MonitoringComponentConfigEnableComponentsItem.fromValue,
        ),
      ),
    );
  }
}

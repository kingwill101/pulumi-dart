// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_component_config_enable_components_item_container_v1beta1.dart';

/// MonitoringComponentConfig is cluster monitoring component configuration.
class const MonitoringComponentConfigContainerV1beta1({
  /// Select components to collect metrics. An empty set would disable all monitoring.
  final pulumi.Input<
    List<MonitoringComponentConfigEnableComponentsItemContainerV1beta1>?
  >?
  enableComponents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableComponents':
          ?pulumi.Input.mapOptionalInputValue<
            List<MonitoringComponentConfigEnableComponentsItemContainerV1beta1>,
            List<String>
          >(
            enableComponents,
            (value) =>
                pulumi.Input.encodeList<
                  MonitoringComponentConfigEnableComponentsItemContainerV1beta1,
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
          MonitoringComponentConfigEnableComponentsItemContainerV1beta1
              .fromValue,
        ),
      ),
    );
  }
}

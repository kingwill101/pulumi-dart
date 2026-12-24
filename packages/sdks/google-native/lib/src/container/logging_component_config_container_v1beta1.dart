// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_component_config_enable_components_item_container_v1beta1.dart';

/// LoggingComponentConfig is cluster logging component configuration.
class const LoggingComponentConfigContainerV1beta1({
  /// Select components to collect logs. An empty set would disable all logging.
  final pulumi.Input<
    List<LoggingComponentConfigEnableComponentsItemContainerV1beta1>?
  >?
  enableComponents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableComponents':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoggingComponentConfigEnableComponentsItemContainerV1beta1>,
            List<String>
          >(
            enableComponents,
            (value) =>
                pulumi.Input.encodeList<
                  LoggingComponentConfigEnableComponentsItemContainerV1beta1,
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
          LoggingComponentConfigEnableComponentsItemContainerV1beta1.fromValue,
        ),
      ),
    );
  }
}

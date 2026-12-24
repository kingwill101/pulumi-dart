// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_component_config_enable_components_item.dart';

/// LoggingComponentConfig is cluster logging component configuration.
class const LoggingComponentConfig({
  /// Select components to collect logs. An empty set would disable all logging.
  final pulumi.Input<List<LoggingComponentConfigEnableComponentsItem>?>?
  enableComponents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableComponents':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoggingComponentConfigEnableComponentsItem>,
            List<String>
          >(
            enableComponents,
            (value) =>
                pulumi.Input.encodeList<
                  LoggingComponentConfigEnableComponentsItem,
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
          LoggingComponentConfigEnableComponentsItem.fromValue,
        ),
      ),
    );
  }
}

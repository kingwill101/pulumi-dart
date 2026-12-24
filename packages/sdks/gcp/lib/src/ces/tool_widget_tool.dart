// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_widget_tool_data_mapping.dart';
import 'tool_widget_tool_parameters.dart';
import 'tool_widget_tool_text_response_config.dart';

class const ToolWidgetTool({
  /// Optional. The mapping that defines how data from a source tool is mapped to the
  /// widget's input parameters.
  /// Structure is documented below.
  final pulumi.Input<ToolWidgetToolDataMapping?>? dataMapping,

  /// Optional. The description of the widget tool.
  final pulumi.Input<String?>? description,

  /// Required. The display name of the widget tool.
  required final pulumi.Input<String> name,

  /// Optional. The input parameters of the widget tool. Represents a Schema object.
  /// Structure is documented below.
  final pulumi.Input<ToolWidgetToolParameters?>? parameters,

  /// Optional. Configuration for always-included text responses.
  /// Structure is documented below.
  final pulumi.Input<ToolWidgetToolTextResponseConfig?>? textResponseConfig,

  /// Optional. Configuration for rendering the widget. Represents a JSON object.
  final pulumi.Input<String?>? uiConfig,

  /// Optional. The type of the widget tool. If not specified, the default type will be CUSTOMIZED.
  /// Possible values:
  /// WIDGET_TYPE_UNSPECIFIED
  /// CUSTOM
  /// PRODUCT_CAROUSEL
  /// PRODUCT_DETAILS
  /// QUICK_ACTIONS
  /// PRODUCT_COMPARISON
  /// ADVANCED_PRODUCT_DETAILS
  /// SHORT_FORM
  /// OVERALL_SATISFACTION
  /// ORDER_SUMMARY
  /// APPOINTMENT_DETAILS
  /// APPOINTMENT_SCHEDULER
  /// CONTACT_FORM
  /// Possible values are: `WIDGET_TYPE_UNSPECIFIED`, `CUSTOM`, `PRODUCT_CAROUSEL`, `PRODUCT_DETAILS`, `QUICK_ACTIONS`, `PRODUCT_COMPARISON`, `ADVANCED_PRODUCT_DETAILS`, `SHORT_FORM`, `OVERALL_SATISFACTION`, `ORDER_SUMMARY`, `APPOINTMENT_DETAILS`, `APPOINTMENT_SCHEDULER`, `CONTACT_FORM`.
  final pulumi.Input<String?>? widgetType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataMapping':
          ?pulumi.Input.mapOptionalInputValue<
            ToolWidgetToolDataMapping,
            Map<String, dynamic>
          >(dataMapping, (value) => value.toMap()),
      'description': ?description,
      'name': name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            ToolWidgetToolParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'textResponseConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolWidgetToolTextResponseConfig,
            Map<String, dynamic>
          >(textResponseConfig, (value) => value.toMap()),
      'uiConfig': ?uiConfig,
      'widgetType': ?widgetType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataMapping: pulumi.decodeOptionalObjectInput(
        map['dataMapping'],
        ToolWidgetToolDataMapping.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalObjectInput(
        map['parameters'],
        ToolWidgetToolParameters.fromMap,
      ),
      textResponseConfig: pulumi.decodeOptionalObjectInput(
        map['textResponseConfig'],
        ToolWidgetToolTextResponseConfig.fromMap,
      ),
      uiConfig: pulumi.decodeOptionalInput(
        map['uiConfig'],
        pulumi.decodeString,
      ),
      widgetType: pulumi.decodeOptionalInput(
        map['widgetType'],
        pulumi.decodeString,
      ),
    );
  }
}

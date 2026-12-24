// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'widget_response.dart';

/// A basic layout divides the available space into vertical columns of equal width and arranges a list of widgets using a row-first strategy.
class const GridLayoutResponse({
  /// The number of columns into which the view's width is divided. If omitted or set to zero, a system default will be used while rendering.
  required final pulumi.Input<String> columns,

  /// The informational elements that are arranged into the columns row-first.
  required final pulumi.Input<List<WidgetResponse>> widgets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns': columns,
      'widgets':
          pulumi.Input.mapInputValue<
            List<WidgetResponse>,
            List<Map<String, dynamic>>
          >(
            widgets,
            (value) =>
                pulumi.Input.encodeList<WidgetResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeInput(map['columns'], pulumi.decodeString),
      widgets: pulumi.decodeInput(
        map['widgets'],
        (value) => pulumi.decodeObjectList(value, WidgetResponse.fromMap),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'widget_response.dart';

/// Defines the layout properties and content for a column.
class const ColumnResponse({
  /// The relative weight of this column. The column weight is used to adjust the width of columns on the screen (relative to peers). Greater the weight, greater the width of the column on the screen. If omitted, a value of 1 is used while rendering.
  required final pulumi.Input<String> weight,

  /// The display widgets arranged vertically in this column.
  required final pulumi.Input<List<WidgetResponse>> widgets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'weight': weight,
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
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeString),
      widgets: pulumi.decodeInput(
        map['widgets'],
        (value) => pulumi.decodeObjectList(value, WidgetResponse.fromMap),
      ),
    );
  }
}

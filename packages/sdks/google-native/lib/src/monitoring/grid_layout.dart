// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'widget.dart';

/// A basic layout divides the available space into vertical columns of equal width and arranges a list of widgets using a row-first strategy.
class const GridLayout({
  /// The number of columns into which the view's width is divided. If omitted or set to zero, a system default will be used while rendering.
  final pulumi.Input<String?>? columns,

  /// The informational elements that are arranged into the columns row-first.
  final pulumi.Input<List<Widget>?>? widgets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns': ?columns,
      'widgets':
          ?pulumi.Input.mapOptionalInputValue<
            List<Widget>,
            List<Map<String, dynamic>>
          >(
            widgets,
            (value) => pulumi.Input.encodeList<Widget, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(map['columns'], pulumi.decodeString),
      widgets: pulumi.decodeOptionalInput(
        map['widgets'],
        (value) => pulumi.decodeObjectList(value, Widget.fromMap),
      ),
    );
  }
}

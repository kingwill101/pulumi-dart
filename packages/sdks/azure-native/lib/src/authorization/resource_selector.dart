// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'selector.dart';

/// The resource selector to filter policies by resource properties.
class const ResourceSelector({
  /// The name of the resource selector.
  final pulumi.Input<String?>? name,

  /// The list of the selector expressions.
  final pulumi.Input<List<Selector>?>? selectors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'selectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<Selector>,
            List<Map<String, dynamic>>
          >(
            selectors,
            (value) => pulumi.Input.encodeList<Selector, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      selectors: pulumi.decodeOptionalInput(
        map['selectors'],
        (value) => pulumi.decodeObjectList(value, Selector.fromMap),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trail_advanced_event_selector_field_selector.dart';

class const TrailAdvancedEventSelector({
  /// Specifies the selector statements in an advanced event selector. Fields documented below.
  required final pulumi.Input<List<TrailAdvancedEventSelectorFieldSelector>>
  fieldSelectors,

  /// Name of the trail.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldSelectors':
          pulumi.Input.mapInputValue<
            List<TrailAdvancedEventSelectorFieldSelector>,
            List<Map<String, dynamic>>
          >(
            fieldSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  TrailAdvancedEventSelectorFieldSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldSelectors: pulumi.decodeInput(
        map['fieldSelectors'],
        (value) => pulumi.decodeObjectList(
          value,
          TrailAdvancedEventSelectorFieldSelector.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}

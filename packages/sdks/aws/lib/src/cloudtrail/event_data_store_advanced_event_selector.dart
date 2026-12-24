// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_data_store_advanced_event_selector_field_selector.dart';

class const EventDataStoreAdvancedEventSelector({
  /// Specifies the selector statements in an advanced event selector. Fields documented below.
  final pulumi.Input<List<EventDataStoreAdvancedEventSelectorFieldSelector>?>?
  fieldSelectors,

  /// Specifies the name of the advanced event selector.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldSelectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<EventDataStoreAdvancedEventSelectorFieldSelector>,
            List<Map<String, dynamic>>
          >(
            fieldSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  EventDataStoreAdvancedEventSelectorFieldSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldSelectors: pulumi.decodeOptionalInput(
        map['fieldSelectors'],
        (value) => pulumi.decodeObjectList(
          value,
          EventDataStoreAdvancedEventSelectorFieldSelector.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Filters configuration for the Event Subscription.
class const FiltersConfigurationResponse({
  /// An array of filters that are used for filtering event subscriptions.
  final pulumi.Input<List<dynamic>?>? filters,

  /// A list of applicable event types that need to be part of the event subscription. If it is desired to subscribe to all default event types, set the IncludedEventTypes to null.
  final pulumi.Input<List<String>?>? includedEventTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?filters,
      'includedEventTypes': ?includedEventTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      includedEventTypes: pulumi.decodeOptionalInput(
        map['includedEventTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

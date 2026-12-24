// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'advanced_field_selector_response.dart';

/// Definition of AdvancedEventSelector
class const AdvancedEventSelectorResponse({
  /// Contains all selector statements in an advanced event selector.
  final pulumi.Input<List<AdvancedFieldSelectorResponse>?>? fieldSelectors,

  /// An optional, descriptive name for an advanced event selector, such as 'Log data events for only two S3 buckets'.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldSelectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<AdvancedFieldSelectorResponse>,
            List<Map<String, dynamic>>
          >(
            fieldSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  AdvancedFieldSelectorResponse,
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
          AdvancedFieldSelectorResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}

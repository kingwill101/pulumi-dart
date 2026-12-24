// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of AdvancedFieldSelector
class const AdvancedFieldSelectorResponse({
  /// An operator that includes events that match the last few characters of the event record field specified as the value of Field.
  final pulumi.Input<List<String>?>? endsWith,

  /// An operator that includes events that match the exact value of the event record field specified as the value of Field. This is the only valid operator that you can use with the readOnly, eventCategory, and resources.type fields.
  final pulumi.Input<List<String>?>? equals,

  /// A field in an event record on which to filter events to be logged. Supported fields include readOnly, eventCategory, eventSource (for management events), eventName, resources.type, and resources.ARN.
  final pulumi.Input<String?>? field,

  /// An operator that excludes events that match the last few characters of the event record field specified as the value of Field.
  final pulumi.Input<List<String>?>? notEndsWith,

  /// An operator that excludes events that match the exact value of the event record field specified as the value of Field.
  final pulumi.Input<List<String>?>? notEquals,

  /// An operator that excludes events that match the first few characters of the event record field specified as the value of Field.
  final pulumi.Input<List<String>?>? notStartsWith,

  /// An operator that includes events that match the first few characters of the event record field specified as the value of Field.
  final pulumi.Input<List<String>?>? startsWith,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endsWith': ?endsWith,
      'equals': ?equals,
      'field': ?field,
      'notEndsWith': ?notEndsWith,
      'notEquals': ?notEquals,
      'notStartsWith': ?notStartsWith,
      'startsWith': ?startsWith,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endsWith: pulumi.decodeOptionalInput(
        map['endsWith'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      equals: pulumi.decodeOptionalInput(
        map['equals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      field: pulumi.decodeOptionalInput(map['field'], pulumi.decodeString),
      notEndsWith: pulumi.decodeOptionalInput(
        map['notEndsWith'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notEquals: pulumi.decodeOptionalInput(
        map['notEquals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notStartsWith: pulumi.decodeOptionalInput(
        map['notStartsWith'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      startsWith: pulumi.decodeOptionalInput(
        map['startsWith'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

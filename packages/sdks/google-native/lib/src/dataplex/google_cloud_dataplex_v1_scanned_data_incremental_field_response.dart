// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A data range denoted by a pair of start/end values of a field.
class const GoogleCloudDataplexV1ScannedDataIncrementalFieldResponse({
  /// Value that marks the end of the range.
  required final pulumi.Input<String> end,

  /// The field that contains values which monotonically increases over time (e.g. a timestamp column).
  required final pulumi.Input<String> field,

  /// Value that marks the start of the range.
  required final pulumi.Input<String> start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'end': end, 'field': field, 'start': start};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeInput(map['end'], pulumi.decodeString),
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
      start: pulumi.decodeInput(map['start'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Date range of the data to export.
class const GoogleCloudApigeeV1DateRange({
  /// End date (exclusive) of the data to export in the format `yyyy-mm-dd`. The date range ends at 00:00:00 UTC on the end date- which will not be in the output.
  required final pulumi.Input<String> end,

  /// Start date of the data to export in the format `yyyy-mm-dd`. The date range begins at 00:00:00 UTC on the start date.
  required final pulumi.Input<String> start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'end': end, 'start': start};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeInput(map['end'], pulumi.decodeString),
      start: pulumi.decodeInput(map['start'], pulumi.decodeString),
    );
  }
}

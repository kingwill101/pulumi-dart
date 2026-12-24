// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The date range for data in the export. This should only be specified with timeFrame set to 'Custom'. The maximum date range is 3 months.
class const ExportTimePeriodResponse({
  /// The start date for export data.
  required final pulumi.Input<String> from,

  /// The end date for export data.
  required final pulumi.Input<String> to,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'from': from, 'to': to};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      from: pulumi.decodeInput(map['from'], pulumi.decodeString),
      to: pulumi.decodeInput(map['to'], pulumi.decodeString),
    );
  }
}

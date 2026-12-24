// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Top N non-null values in the scanned data.
class const GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoTopNValueResponse({
  /// Count of the corresponding value in the scanned data.
  required final pulumi.Input<String> count,

  /// Ratio of the corresponding value in the field against the total number of rows in the scanned data.
  required final pulumi.Input<double> ratio,

  /// String value of a top N non-null value.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'ratio': ratio, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeString),
      ratio: pulumi.decodeInput(map['ratio'], pulumi.decodeNumber),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}

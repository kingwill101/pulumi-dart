// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Float values.
class const GoogleCloudContentwarehouseV1FloatArrayResponse({
  /// List of float values.
  required final pulumi.Input<List<double>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'values': values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
    );
  }
}

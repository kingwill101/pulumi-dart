// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoogleCloudMlV1StudyConfigParameterSpecDiscreteValueSpecResponse({
  /// Must be specified if type is `DISCRETE`. A list of feasible points. The list should be in strictly increasing order. For instance, this parameter might have possible settings of 1.5, 2.5, and 4.0. This list should not contain more than 1,000 values.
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

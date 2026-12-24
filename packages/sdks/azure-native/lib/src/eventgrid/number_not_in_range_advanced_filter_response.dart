// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NumberNotInRange Advanced Filter.
class const NumberNotInRangeAdvancedFilterResponse({
  /// The field/property in the event based on which you want to filter.
  final pulumi.Input<String?>? key,

  /// The operator type used for filtering, e.g., NumberIn, StringContains, BoolEquals and others.
  /// Expected value is 'NumberNotInRange'.
  required final pulumi.Input<String> operatorType,

  /// The set of filter values.
  final pulumi.Input<List<List<double>>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': ?key,
      'operatorType': operatorType,
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      operatorType: pulumi.decodeInput(
        map['operatorType'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeNumber),
        ),
      ),
    );
  }
}

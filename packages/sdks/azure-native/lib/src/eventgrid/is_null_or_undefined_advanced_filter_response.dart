// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IsNullOrUndefined Advanced Filter.
class const IsNullOrUndefinedAdvancedFilterResponse({
  /// The field/property in the event based on which you want to filter.
  final pulumi.Input<String?>? key,

  /// The operator type used for filtering, e.g., NumberIn, StringContains, BoolEquals and others.
  /// Expected value is 'IsNullOrUndefined'.
  required final pulumi.Input<String> operatorType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': ?key, 'operatorType': operatorType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      operatorType: pulumi.decodeInput(
        map['operatorType'],
        pulumi.decodeString,
      ),
    );
  }
}

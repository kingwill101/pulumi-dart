// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TokenValidationRulesSelectorExclude({
  /// Excluded operation IDs.
  final pulumi.Input<List<String>?>? operationIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'operationIds': ?operationIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operationIds: pulumi.decodeOptionalInput(
        map['operationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

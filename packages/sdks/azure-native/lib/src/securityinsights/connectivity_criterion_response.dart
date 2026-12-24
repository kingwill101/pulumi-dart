// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The criteria by which we determine whether the connector is connected or not.
/// For Example, use a KQL query to check if  the expected data type is flowing).
class const ConnectivityCriterionResponse({
  /// Gets or sets the type of connectivity.
  required final pulumi.Input<String> type,

  /// Gets or sets the queries for checking connectivity.
  final pulumi.Input<List<String>?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(
        map['value'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

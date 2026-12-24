// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message describing compute engine instance filter
class const GceInstanceFilter({
  /// Service account of compute engine
  final pulumi.Input<List<String>?>? serviceAccounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceAccounts': ?serviceAccounts};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceAccounts: pulumi.decodeOptionalInput(
        map['serviceAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

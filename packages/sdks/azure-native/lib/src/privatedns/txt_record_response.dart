// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A TXT record.
class const TxtRecordResponse({
  /// The text value of this TXT record.
  final pulumi.Input<List<String>?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptionalInput(
        map['value'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

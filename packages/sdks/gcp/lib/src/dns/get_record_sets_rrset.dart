// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRecordSetsRrset({
  /// The name of the record set to filter by.
  required final pulumi.Input<String> name,

  /// A list of the record set's data (e.g., IP addresses, target names).
  required final pulumi.Input<List<String>> rrdatas,

  /// The time-to-live of this record set (seconds).
  required final pulumi.Input<int> ttl,

  /// The type of the record set to filter by.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'rrdatas': rrdatas,
      'ttl': ttl,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rrdatas: pulumi.decodeInput(
        map['rrdatas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

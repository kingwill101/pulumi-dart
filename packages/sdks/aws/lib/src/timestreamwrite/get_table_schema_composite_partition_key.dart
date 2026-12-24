// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTableSchemaCompositePartitionKey({
  /// Level of enforcement for the specification of a dimension key in ingested records.
  required final pulumi.Input<String> enforcementInRecord,

  /// Name of the Timestream table.
  required final pulumi.Input<String> name,

  /// Type of partition key.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enforcementInRecord': enforcementInRecord,
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enforcementInRecord: pulumi.decodeInput(
        map['enforcementInRecord'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

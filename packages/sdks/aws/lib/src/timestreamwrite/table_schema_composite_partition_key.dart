// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableSchemaCompositePartitionKey({
  /// Level of enforcement for the specification of a dimension key in ingested records. Valid values: `REQUIRED`, `OPTIONAL`.
  final pulumi.Input<String?>? enforcementInRecord,

  /// Name of the attribute used for a dimension key.
  final pulumi.Input<String?>? name,

  /// Type of the partition key. Valid values: `DIMENSION`, `MEASURE`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enforcementInRecord': ?enforcementInRecord,
      'name': ?name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enforcementInRecord: pulumi.decodeOptionalInput(
        map['enforcementInRecord'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalyticsApplicationReferenceDataSourcesSchemaRecordColumn({
  final pulumi.Input<String?>? mapping,

  /// Name of the Kinesis Analytics Application.
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> sqlType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mapping': ?mapping,
      'name': name,
      'sqlType': sqlType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mapping: pulumi.decodeOptionalInput(map['mapping'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sqlType: pulumi.decodeInput(map['sqlType'], pulumi.decodeString),
    );
  }
}

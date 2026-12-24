// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiSearchInstancesResultCustomMetadata({
  /// Available values: "text", "number", "boolean", "datetime".
  required final pulumi.Input<String> dataType,
  required final pulumi.Input<String> fieldName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataType': dataType, 'fieldName': fieldName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeInput(map['dataType'], pulumi.decodeString),
      fieldName: pulumi.decodeInput(map['fieldName'], pulumi.decodeString),
    );
  }
}

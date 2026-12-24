// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiSearchInstancesResultRetrievalOptionsBoostBy({
  /// Available values: "number", "datetime", "text", "boolean".
  required final pulumi.Input<String> dataType,

  /// Available values: "asc", "desc", "exists", "notExists".
  required final pulumi.Input<String> direction,
  required final pulumi.Input<String> field,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataType': dataType,
      'direction': direction,
      'field': field,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeInput(map['dataType'], pulumi.decodeString),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
    );
  }
}

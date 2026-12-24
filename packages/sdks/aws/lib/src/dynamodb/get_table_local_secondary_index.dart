// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTableLocalSecondaryIndex({
  /// Name of the DynamoDB table.
  required final pulumi.Input<String> name,
  required final pulumi.Input<List<String>> nonKeyAttributes,
  required final pulumi.Input<String> projectionType,
  required final pulumi.Input<String> rangeKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'nonKeyAttributes': nonKeyAttributes,
      'projectionType': projectionType,
      'rangeKey': rangeKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nonKeyAttributes: pulumi.decodeInput(
        map['nonKeyAttributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      projectionType: pulumi.decodeInput(
        map['projectionType'],
        pulumi.decodeString,
      ),
      rangeKey: pulumi.decodeInput(map['rangeKey'], pulumi.decodeString),
    );
  }
}

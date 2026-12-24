// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataSetRowLevelPermissionTagConfigurationTagRule({
  required final pulumi.Input<String> columnName,
  required final pulumi.Input<String> matchAllValue,
  required final pulumi.Input<String> tagKey,
  required final pulumi.Input<String> tagMultiValueDelimiter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnName': columnName,
      'matchAllValue': matchAllValue,
      'tagKey': tagKey,
      'tagMultiValueDelimiter': tagMultiValueDelimiter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
      matchAllValue: pulumi.decodeInput(
        map['matchAllValue'],
        pulumi.decodeString,
      ),
      tagKey: pulumi.decodeInput(map['tagKey'], pulumi.decodeString),
      tagMultiValueDelimiter: pulumi.decodeInput(
        map['tagMultiValueDelimiter'],
        pulumi.decodeString,
      ),
    );
  }
}

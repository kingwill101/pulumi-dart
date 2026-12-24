// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSetRowLevelPermissionTagConfigurationTagRule({
  /// Column name that a tag key is assigned to.
  required final pulumi.Input<String> columnName,

  /// String that you want to use to filter by all the values in a column in the dataset and don’t want to list the values one by one.
  final pulumi.Input<String?>? matchAllValue,

  /// Unique key for a tag.
  required final pulumi.Input<String> tagKey,

  /// String that you want to use to delimit the values when you pass the values at run time.
  final pulumi.Input<String?>? tagMultiValueDelimiter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnName': columnName,
      'matchAllValue': ?matchAllValue,
      'tagKey': tagKey,
      'tagMultiValueDelimiter': ?tagMultiValueDelimiter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
      matchAllValue: pulumi.decodeOptionalInput(
        map['matchAllValue'],
        pulumi.decodeString,
      ),
      tagKey: pulumi.decodeInput(map['tagKey'], pulumi.decodeString),
      tagMultiValueDelimiter: pulumi.decodeOptionalInput(
        map['tagMultiValueDelimiter'],
        pulumi.decodeString,
      ),
    );
  }
}

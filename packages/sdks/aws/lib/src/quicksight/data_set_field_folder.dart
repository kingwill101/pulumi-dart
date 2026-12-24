// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSetFieldFolder({
  /// Array of column names to add to the folder. A column can only be in one folder.
  final pulumi.Input<List<String>?>? columns,

  /// Field folder description.
  final pulumi.Input<String?>? description,

  /// Key of the field folder map.
  required final pulumi.Input<String> fieldFoldersId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns': ?columns,
      'description': ?description,
      'fieldFoldersId': fieldFoldersId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fieldFoldersId: pulumi.decodeInput(
        map['fieldFoldersId'],
        pulumi.decodeString,
      ),
    );
  }
}

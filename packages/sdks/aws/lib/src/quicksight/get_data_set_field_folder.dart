// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataSetFieldFolder({
  required final pulumi.Input<List<String>> columns,
  required final pulumi.Input<String> description,
  required final pulumi.Input<String> fieldFoldersId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns': columns,
      'description': description,
      'fieldFoldersId': fieldFoldersId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeInput(
        map['columns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      fieldFoldersId: pulumi.decodeInput(
        map['fieldFoldersId'],
        pulumi.decodeString,
      ),
    );
  }
}

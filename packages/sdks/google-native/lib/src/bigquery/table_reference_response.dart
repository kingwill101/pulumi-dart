// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableReferenceResponse({
  /// [Required] The ID of the dataset containing this table.
  required final pulumi.Input<String> datasetId,

  /// [Required] The ID of the project containing this table.
  required final pulumi.Input<String> project,

  /// [Required] The ID of the table. The ID must contain only letters (a-z, A-Z), numbers (0-9), or underscores (_). The maximum length is 1,024 characters.
  required final pulumi.Input<String> tableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetId': datasetId,
      'project': project,
      'tableId': tableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      tableId: pulumi.decodeInput(map['tableId'], pulumi.decodeString),
    );
  }
}

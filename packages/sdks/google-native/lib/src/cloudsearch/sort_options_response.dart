// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SortOptionsResponse({
  /// The name of the operator corresponding to the field to sort on. The corresponding property must be marked as sortable.
  required final pulumi.Input<String> operatorName,

  /// Ascending is the default sort order
  required final pulumi.Input<String> sortOrder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operatorName': operatorName,
      'sortOrder': sortOrder,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operatorName: pulumi.decodeInput(
        map['operatorName'],
        pulumi.decodeString,
      ),
      sortOrder: pulumi.decodeInput(map['sortOrder'], pulumi.decodeString),
    );
  }
}

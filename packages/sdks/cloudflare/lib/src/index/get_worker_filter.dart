// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkerFilter({
  /// Sort direction.
  /// Available values: "asc", "desc".
  required final pulumi.Input<String> order,

  /// Property to sort results by.
  /// Available values: "deployed*on", "updated*on", "createdOn", "name".
  required final pulumi.Input<String> orderBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'order': order, 'orderBy': orderBy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      order: pulumi.decodeInput(map['order'], pulumi.decodeString),
      orderBy: pulumi.decodeInput(map['orderBy'], pulumi.decodeString),
    );
  }
}

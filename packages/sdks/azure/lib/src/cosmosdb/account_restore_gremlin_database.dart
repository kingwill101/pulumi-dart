// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountRestoreGremlinDatabase({
  /// A list of the Graph names for the restore request. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? graphNames,

  /// The Gremlin Database name for the restore request. Changing this forces a new resource to be created.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'graphNames': ?graphNames, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      graphNames: pulumi.decodeOptionalInput(
        map['graphNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}

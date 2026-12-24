// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountRestoreDatabase({
  /// A list of the collection names for the restore request. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? collectionNames,

  /// The database name for the restore request. Changing this forces a new resource to be created.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'collectionNames': ?collectionNames, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionNames: pulumi.decodeOptionalInput(
        map['collectionNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}

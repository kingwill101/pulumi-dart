// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccessPolicyAssociationAccessScope({
  /// The namespaces to which the access scope applies when type is namespace.
  final pulumi.Input<List<String>?>? namespaces,

  /// Valid values are `namespace` or `cluster`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'namespaces': ?namespaces, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespaces: pulumi.decodeOptionalInput(
        map['namespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

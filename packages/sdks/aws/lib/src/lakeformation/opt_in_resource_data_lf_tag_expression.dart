// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OptInResourceDataLfTagExpression({
  /// Identifier for the Data Catalog. By default, it is the account ID of the caller.
  final pulumi.Input<String?>? catalogId,

  /// Name of the LF-Tag expression to grant permissions on.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'catalogId': ?catalogId, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}

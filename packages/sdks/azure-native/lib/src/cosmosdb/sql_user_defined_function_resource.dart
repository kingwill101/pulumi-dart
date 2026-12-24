// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cosmos DB SQL userDefinedFunction resource object
class const SqlUserDefinedFunctionResource({
  /// Body of the User Defined Function
  final pulumi.Input<String?>? body,

  /// Name of the Cosmos DB SQL userDefinedFunction
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'body': ?body, 'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}

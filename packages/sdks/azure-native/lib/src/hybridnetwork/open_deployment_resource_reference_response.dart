// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Non secret deployment resource id reference.
class const OpenDeploymentResourceReferenceResponse({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The resource reference arm id type.
  /// Expected value is 'Open'.
  required final pulumi.Input<String> idType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'idType': idType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      idType: pulumi.decodeInput(map['idType'], pulumi.decodeString),
    );
  }
}

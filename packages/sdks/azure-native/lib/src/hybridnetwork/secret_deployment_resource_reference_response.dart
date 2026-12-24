// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Secret deployment resource id reference.
class const SecretDeploymentResourceReferenceResponse({
  /// The resource reference arm id type.
  /// Expected value is 'Secret'.
  required final pulumi.Input<String> idType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'idType': idType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(idType: pulumi.decodeInput(map['idType'], pulumi.decodeString));
  }
}

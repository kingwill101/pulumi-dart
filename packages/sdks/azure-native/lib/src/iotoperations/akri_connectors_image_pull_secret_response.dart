// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AkriConnectorsImagePullSecret properties.
class const AkriConnectorsImagePullSecretResponse({
  /// The name of the image pull secret.
  required final pulumi.Input<String> secretRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secretRef': secretRef};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretRef: pulumi.decodeInput(map['secretRef'], pulumi.decodeString),
    );
  }
}

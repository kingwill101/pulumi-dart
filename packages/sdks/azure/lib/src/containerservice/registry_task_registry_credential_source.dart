// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistryTaskRegistryCredentialSource({
  /// The login mode for the source registry. Possible values are `None` and `Default`.
  required final pulumi.Input<String> loginMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'loginMode': loginMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loginMode: pulumi.decodeInput(map['loginMode'], pulumi.decodeString),
    );
  }
}

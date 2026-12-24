// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KeyVaultContact({
  required final pulumi.Input<String> email,

  /// Specifies the name of the Key Vault. Changing this forces a new resource to be created. The name must be globally unique. If the vault is in a recoverable state then the vault will need to be purged before reusing the name.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? phone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': email, 'name': ?name, 'phone': ?phone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      phone: pulumi.decodeOptionalInput(map['phone'], pulumi.decodeString),
    );
  }
}

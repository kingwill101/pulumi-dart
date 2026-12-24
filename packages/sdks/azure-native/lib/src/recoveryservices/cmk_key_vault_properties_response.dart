// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of the Key Vault which hosts CMK
class const CmkKeyVaultPropertiesResponse({
  /// The key uri of the Customer Managed Key
  final pulumi.Input<String?>? keyUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyUri': ?keyUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyUri: pulumi.decodeOptionalInput(map['keyUri'], pulumi.decodeString),
    );
  }
}

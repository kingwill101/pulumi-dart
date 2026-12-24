import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudConnectionSecretStore({
  /// The key vault id to store secret.
  required final pulumi.Input<String> keyVaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyVaultId': keyVaultId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
    );
  }
}

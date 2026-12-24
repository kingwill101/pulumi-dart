import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSnapshotEncryptionSettingDiskEncryptionKey({
  required final pulumi.Input<String> secretUrl,
  required final pulumi.Input<String> sourceVaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretUrl': secretUrl,
      'sourceVaultId': sourceVaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretUrl: pulumi.decodeInput(map['secretUrl'], pulumi.decodeString),
      sourceVaultId: pulumi.decodeInput(
        map['sourceVaultId'],
        pulumi.decodeString,
      ),
    );
  }
}

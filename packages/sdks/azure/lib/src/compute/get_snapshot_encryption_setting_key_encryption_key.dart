// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSnapshotEncryptionSettingKeyEncryptionKey({
  required final pulumi.Input<String> keyUrl,
  required final pulumi.Input<String> sourceVaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyUrl': keyUrl, 'sourceVaultId': sourceVaultId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyUrl: pulumi.decodeInput(map['keyUrl'], pulumi.decodeString),
      sourceVaultId: pulumi.decodeInput(
        map['sourceVaultId'],
        pulumi.decodeString,
      ),
    );
  }
}

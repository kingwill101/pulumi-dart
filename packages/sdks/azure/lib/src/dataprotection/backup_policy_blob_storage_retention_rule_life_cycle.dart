// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackupPolicyBlobStorageRetentionRuleLifeCycle({
  /// The type of data store. The only possible value is `VaultStore`. Changing this forces a new Backup Policy Blob Storage to be created.
  required final pulumi.Input<String> dataStoreType,

  /// The retention duration up to which the backups are to be retained in the data stores. It should follow `ISO 8601` duration format. Changing this forces a new Backup Policy Blob Storage to be created.
  required final pulumi.Input<String> duration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStoreType': dataStoreType,
      'duration': duration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStoreType: pulumi.decodeInput(
        map['dataStoreType'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
    );
  }
}

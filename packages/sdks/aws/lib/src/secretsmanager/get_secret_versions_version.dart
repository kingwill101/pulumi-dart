// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSecretVersionsVersion({
  /// Date and time this version of the secret was created.
  required final pulumi.Input<String> createdTime,

  /// Date that this version of the secret was last accessed.
  required final pulumi.Input<String> lastAccessedDate,

  /// Unique version identifier of this version of the secret.
  required final pulumi.Input<String> versionId,

  /// List of staging labels attached to the version.
  required final pulumi.Input<List<String>> versionStages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdTime': createdTime,
      'lastAccessedDate': lastAccessedDate,
      'versionId': versionId,
      'versionStages': versionStages,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdTime: pulumi.decodeInput(map['createdTime'], pulumi.decodeString),
      lastAccessedDate: pulumi.decodeInput(
        map['lastAccessedDate'],
        pulumi.decodeString,
      ),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
      versionStages: pulumi.decodeInput(
        map['versionStages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

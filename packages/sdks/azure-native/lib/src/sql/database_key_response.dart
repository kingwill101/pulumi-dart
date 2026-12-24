// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Database level key used for encryption at rest.
class const DatabaseKeyResponse({
  /// The database key creation date.
  required final pulumi.Input<String> creationDate,

  /// Subregion of the server key.
  required final pulumi.Input<String> subregion,

  /// Thumbprint of the database key.
  required final pulumi.Input<String> thumbprint,

  /// The database key type. Only supported value is 'AzureKeyVault'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationDate': creationDate,
      'subregion': subregion,
      'thumbprint': thumbprint,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationDate: pulumi.decodeInput(
        map['creationDate'],
        pulumi.decodeString,
      ),
      subregion: pulumi.decodeInput(map['subregion'], pulumi.decodeString),
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

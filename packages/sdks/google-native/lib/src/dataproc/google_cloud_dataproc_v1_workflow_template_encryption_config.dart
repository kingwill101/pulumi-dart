// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Encryption settings for the encrypting customer core content. NEXT ID: 2
class const GoogleCloudDataprocV1WorkflowTemplateEncryptionConfig({
  /// Optional. The Cloud KMS key name to use for encrypting customer core content.
  final pulumi.Input<String?>? kmsKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kmsKey': ?kmsKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
    );
  }
}

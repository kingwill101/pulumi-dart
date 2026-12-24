// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackupPlanBackupConfigEncryptionKey({
  /// Google Cloud KMS encryption key. Format: projects/*/locations/*/keyRings/*/cryptoKeys/*
  required final pulumi.Input<String> gcpKmsEncryptionKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gcpKmsEncryptionKey': gcpKmsEncryptionKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcpKmsEncryptionKey: pulumi.decodeInput(
        map['gcpKmsEncryptionKey'],
        pulumi.decodeString,
      ),
    );
  }
}

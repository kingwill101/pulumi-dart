// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobQueryDestinationEncryptionConfiguration({
  /// Describes the Cloud KMS encryption key that will be used to protect destination BigQuery table.
  /// The BigQuery Service Account associated with your project requires access to this encryption key.
  required final pulumi.Input<String> kmsKeyName,

  /// (Output)
  /// Describes the Cloud KMS encryption key version used to protect destination BigQuery table.
  final pulumi.Input<String?>? kmsKeyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyName': kmsKeyName,
      'kmsKeyVersion': ?kmsKeyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyName: pulumi.decodeInput(map['kmsKeyName'], pulumi.decodeString),
      kmsKeyVersion: pulumi.decodeOptionalInput(
        map['kmsKeyVersion'],
        pulumi.decodeString,
      ),
    );
  }
}

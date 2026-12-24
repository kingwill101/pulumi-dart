// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstantRPAdditionalDetailsResponse({
  final pulumi.Input<String?>? azureBackupRGNamePrefix,
  final pulumi.Input<String?>? azureBackupRGNameSuffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBackupRGNamePrefix': ?azureBackupRGNamePrefix,
      'azureBackupRGNameSuffix': ?azureBackupRGNameSuffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBackupRGNamePrefix: pulumi.decodeOptionalInput(
        map['azureBackupRGNamePrefix'],
        pulumi.decodeString,
      ),
      azureBackupRGNameSuffix: pulumi.decodeOptionalInput(
        map['azureBackupRGNameSuffix'],
        pulumi.decodeString,
      ),
    );
  }
}

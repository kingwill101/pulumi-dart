// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDraftPackagePath.
class const GetDraftPackagePathResult({
  /// The base URL of the storage account.
  final String? baseUrl,

  /// The relative path of the folder hosting package files.
  final String? draftPackagePath,

  /// Expiry date of the SAS token.
  final String? expirationTime,

  /// A SAS token for the storage account to access workspace.
  final String? sasToken,

  /// The relative path for a temporary folder for package creation work.
  final String? workingPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseUrl': ?baseUrl,
      'draftPackagePath': ?draftPackagePath,
      'expirationTime': ?expirationTime,
      'sasToken': ?sasToken,
      'workingPath': ?workingPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseUrl: pulumi.decodeOptional(map['baseUrl'], pulumi.decodeString),
      draftPackagePath: pulumi.decodeOptional(
        map['draftPackagePath'],
        pulumi.decodeString,
      ),
      expirationTime: pulumi.decodeOptional(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      sasToken: pulumi.decodeOptional(map['sasToken'], pulumi.decodeString),
      workingPath: pulumi.decodeOptional(
        map['workingPath'],
        pulumi.decodeString,
      ),
    );
  }
}

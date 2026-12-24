// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata of the enrolled Intune app.
class const EnrolledIntuneAppResponse({
  /// Intune app id.
  required final pulumi.Input<String> appId,

  /// Intune app name.
  required final pulumi.Input<String> appName,

  /// Intune app expected installation path.
  required final pulumi.Input<String> expectedInstallationPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'appName': appName,
      'expectedInstallationPath': expectedInstallationPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      appName: pulumi.decodeInput(map['appName'], pulumi.decodeString),
      expectedInstallationPath: pulumi.decodeInput(
        map['expectedInstallationPath'],
        pulumi.decodeString,
      ),
    );
  }
}

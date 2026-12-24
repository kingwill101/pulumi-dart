// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resources created in GitHub repository.
class const GitHubResourceInfoResponse({
  /// GitHub application installation id.
  final pulumi.Input<String?>? appInstallationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'appInstallationId': ?appInstallationId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appInstallationId: pulumi.decodeOptionalInput(
        map['appInstallationId'],
        pulumi.decodeString,
      ),
    );
  }
}

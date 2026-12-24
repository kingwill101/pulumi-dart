// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDefaultSpaceSettingsJupyterServerAppSettingsCodeRepository({
  /// The URL of the Git repository.
  required final pulumi.Input<String> repositoryUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'repositoryUrl': repositoryUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      repositoryUrl: pulumi.decodeInput(
        map['repositoryUrl'],
        pulumi.decodeString,
      ),
    );
  }
}

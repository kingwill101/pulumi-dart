// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AcceleratorGitRepositoryResponse({
  /// Properties of the auth setting payload.
  required final pulumi.Input<dynamic> authSetting,

  /// Git repository branch to be used.
  final pulumi.Input<String?>? branch,

  /// Git repository commit to be used.
  final pulumi.Input<String?>? commit,

  /// Git repository tag to be used.
  final pulumi.Input<String?>? gitTag,

  /// Interval for checking for updates to Git or image repository.
  final pulumi.Input<int?>? intervalInSeconds,

  /// Folder path inside the git repository to consider as the root of the accelerator or fragment.
  final pulumi.Input<String?>? subPath,

  /// Git repository URL for the accelerator.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authSetting': authSetting,
      'branch': ?branch,
      'commit': ?commit,
      'gitTag': ?gitTag,
      'intervalInSeconds': ?intervalInSeconds,
      'subPath': ?subPath,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authSetting: pulumi.decodeInput(map['authSetting'], (value) => value),
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      commit: pulumi.decodeOptionalInput(map['commit'], pulumi.decodeString),
      gitTag: pulumi.decodeOptionalInput(map['gitTag'], pulumi.decodeString),
      intervalInSeconds: pulumi.decodeOptionalInput(
        map['intervalInSeconds'],
        pulumi.decodeInt,
      ),
      subPath: pulumi.decodeOptionalInput(map['subPath'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}

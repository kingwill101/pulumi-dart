// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppSpecStaticSiteBitbucket({
  /// The name of the branch to use.
  final pulumi.Input<String?>? branch,

  /// Whether to automatically deploy new commits made to the repo.
  final pulumi.Input<bool?>? deployOnPush,

  /// The name of the repo in the format `owner/repo`.
  final pulumi.Input<String?>? repo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': ?branch,
      'deployOnPush': ?deployOnPush,
      'repo': ?repo,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      deployOnPush: pulumi.decodeOptionalInput(
        map['deployOnPush'],
        pulumi.decodeBool,
      ),
      repo: pulumi.decodeOptionalInput(map['repo'], pulumi.decodeString),
    );
  }
}

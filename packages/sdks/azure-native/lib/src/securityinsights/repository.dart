// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// metadata of a repository.
class const Repository({
  /// Branch name of repository.
  required final pulumi.Input<String> branch,

  /// Display url of repository.
  final pulumi.Input<String?>? displayUrl,

  /// Url of repository.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': branch,
      'displayUrl': ?displayUrl,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeInput(map['branch'], pulumi.decodeString),
      displayUrl: pulumi.decodeOptionalInput(
        map['displayUrl'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}

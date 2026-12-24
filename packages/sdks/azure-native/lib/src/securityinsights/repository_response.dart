// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// metadata of a repository.
class const RepositoryResponse({
  /// Branch name of repository.
  required final pulumi.Input<String> branch,

  /// Url to access repository action logs.
  required final pulumi.Input<String> deploymentLogsUrl,

  /// Display url of repository.
  final pulumi.Input<String?>? displayUrl,

  /// Url of repository.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': branch,
      'deploymentLogsUrl': deploymentLogsUrl,
      'displayUrl': ?displayUrl,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeInput(map['branch'], pulumi.decodeString),
      deploymentLogsUrl: pulumi.decodeInput(
        map['deploymentLogsUrl'],
        pulumi.decodeString,
      ),
      displayUrl: pulumi.decodeOptionalInput(
        map['displayUrl'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}

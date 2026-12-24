// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryUri({
  /// (Output)
  /// API is the URI for API access.
  final pulumi.Input<String?>? api,

  /// (Output)
  /// gitHttps is the git HTTPS URI for git operations.
  final pulumi.Input<String?>? gitHttps,

  /// (Output)
  /// HTML is the URI for the user to view the repository in a browser.
  final pulumi.Input<String?>? html,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'api': ?api, 'gitHttps': ?gitHttps, 'html': ?html};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      api: pulumi.decodeOptionalInput(map['api'], pulumi.decodeString),
      gitHttps: pulumi.decodeOptionalInput(
        map['gitHttps'],
        pulumi.decodeString,
      ),
      html: pulumi.decodeOptionalInput(map['html'], pulumi.decodeString),
    );
  }
}

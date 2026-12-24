// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A GitSourceContext denotes a particular revision in a third party Git repository (e.g., GitHub).
class const GitSourceContextContaineranalysisV1beta1({
  /// Git commit hash.
  final pulumi.Input<String?>? revisionId,

  /// Git repository URL.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'revisionId': ?revisionId, 'url': ?url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      revisionId: pulumi.decodeOptionalInput(
        map['revisionId'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}

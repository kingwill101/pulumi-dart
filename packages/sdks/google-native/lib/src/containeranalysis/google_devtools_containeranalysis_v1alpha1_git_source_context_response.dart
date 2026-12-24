// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A GitSourceContext denotes a particular revision in a third party Git repository (e.g., GitHub).
class const GoogleDevtoolsContaineranalysisV1alpha1GitSourceContextResponse({
  /// Git commit hash.
  required final pulumi.Input<String> revisionId,

  /// Git repository URL.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'revisionId': revisionId, 'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      revisionId: pulumi.decodeInput(map['revisionId'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}

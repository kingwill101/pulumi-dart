// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectSecondarySourceBuildStatusConfig({
  /// Specifies the context of the build status CodeBuild sends to the source provider. The usage of
  /// this parameter depends on the source provider.
  final pulumi.Input<String?>? context,

  /// Specifies the target URL of the build status CodeBuild sends to the source provider. The
  /// usage of this parameter depends on the source provider.
  final pulumi.Input<String?>? targetUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'context': ?context, 'targetUrl': ?targetUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeOptionalInput(map['context'], pulumi.decodeString),
      targetUrl: pulumi.decodeOptionalInput(
        map['targetUrl'],
        pulumi.decodeString,
      ),
    );
  }
}

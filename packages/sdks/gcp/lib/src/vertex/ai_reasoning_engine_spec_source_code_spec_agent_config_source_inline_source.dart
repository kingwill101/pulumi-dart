// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineSpecSourceCodeSpecAgentConfigSourceInlineSource({
  /// Required. Input only. The application source code archive, provided as a compressed tarball (.tar.gz) file.
  required final pulumi.Input<String> sourceArchive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourceArchive': sourceArchive};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceArchive: pulumi.decodeInput(
        map['sourceArchive'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineSpecSourceCodeSpecInlineSource({
  /// Required. Input only. The application source code archive, provided as a compressed tarball (.tar.gz) file.
  final pulumi.Input<String?>? sourceArchive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourceArchive': ?sourceArchive};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceArchive: pulumi.decodeOptionalInput(
        map['sourceArchive'],
        pulumi.decodeString,
      ),
    );
  }
}

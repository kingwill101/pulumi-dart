// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityProfileWildfireAnalysisProfileWildfireInlineMlSettingFileException({
  /// The file name associated with the partial hash.
  final pulumi.Input<String?>? filename,

  /// Machine learning partial hash of the file to exclude from WildFire Inline ML analysis.
  required final pulumi.Input<String> partialHash,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filename': ?filename, 'partialHash': partialHash};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filename: pulumi.decodeOptionalInput(
        map['filename'],
        pulumi.decodeString,
      ),
      partialHash: pulumi.decodeInput(map['partialHash'], pulumi.decodeString),
    );
  }
}

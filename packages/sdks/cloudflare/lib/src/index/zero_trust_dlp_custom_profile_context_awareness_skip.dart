// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustDlpCustomProfileContextAwarenessSkip({
  /// If the content type is a file, skip context analysis and return all matches.
  final pulumi.Input<bool?>? files,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'files': ?files};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      files: pulumi.decodeOptionalInput(map['files'], pulumi.decodeBool),
    );
  }
}

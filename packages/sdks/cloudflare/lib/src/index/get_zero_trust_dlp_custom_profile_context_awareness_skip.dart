// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDlpCustomProfileContextAwarenessSkip({
  /// If the content type is a file, skip context analysis and return all matches.
  required final pulumi.Input<bool> files,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'files': files};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(files: pulumi.decodeInput(map['files'], pulumi.decodeBool));
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// File source details.
class const FileSourceInfoResponse({
  /// File share ID.
  required final pulumi.Input<String> shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'shareId': shareId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      shareId: pulumi.decodeInput(map['shareId'], pulumi.decodeString),
    );
  }
}

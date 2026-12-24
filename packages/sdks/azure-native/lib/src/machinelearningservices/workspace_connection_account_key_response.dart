// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Account key object for workspace connection credential.
class const WorkspaceConnectionAccountKeyResponse({
  final pulumi.Input<String?>? key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': ?key};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
    );
  }
}

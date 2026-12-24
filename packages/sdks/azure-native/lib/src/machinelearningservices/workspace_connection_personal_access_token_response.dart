// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkspaceConnectionPersonalAccessTokenResponse({
  final pulumi.Input<String?>? pat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pat': ?pat};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pat: pulumi.decodeOptionalInput(map['pat'], pulumi.decodeString),
    );
  }
}

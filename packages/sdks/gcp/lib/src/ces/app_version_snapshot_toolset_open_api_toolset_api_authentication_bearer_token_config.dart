// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotToolsetOpenApiToolsetApiAuthenticationBearerTokenConfig({
  /// (Output)
  final pulumi.Input<String?>? token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'token': ?token};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
    );
  }
}

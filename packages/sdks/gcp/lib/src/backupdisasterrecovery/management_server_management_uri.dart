// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagementServerManagementUri({
  /// (Output)
  /// The management console api endpoint.
  final pulumi.Input<String?>? api,

  /// (Output)
  /// The management console webUi.
  final pulumi.Input<String?>? webUi,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'api': ?api, 'webUi': ?webUi};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      api: pulumi.decodeOptionalInput(map['api'], pulumi.decodeString),
      webUi: pulumi.decodeOptionalInput(map['webUi'], pulumi.decodeString),
    );
  }
}

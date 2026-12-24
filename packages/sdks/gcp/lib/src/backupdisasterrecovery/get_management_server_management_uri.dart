// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetManagementServerManagementUri({
  /// The management console api endpoint.
  required final pulumi.Input<String> api,

  /// The management console webUi.
  required final pulumi.Input<String> webUi,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'api': api, 'webUi': webUi};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      api: pulumi.decodeInput(map['api'], pulumi.decodeString),
      webUi: pulumi.decodeInput(map['webUi'], pulumi.decodeString),
    );
  }
}

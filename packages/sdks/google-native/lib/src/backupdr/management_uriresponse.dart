// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ManagementURI for the Management Server resource.
class const ManagementURIResponse({
  /// The ManagementServer AGM/RD API URL.
  required final pulumi.Input<String> api,

  /// The ManagementServer AGM/RD WebUI URL.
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

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Property bag from billing account
class const AccountResourceProperties({
  /// Customer owned application ID
  required final pulumi.Input<String> appId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'appId': appId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(appId: pulumi.decodeInput(map['appId'], pulumi.decodeString));
  }
}

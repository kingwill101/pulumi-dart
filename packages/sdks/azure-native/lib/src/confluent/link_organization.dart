// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Link an existing Confluent organization
class const LinkOrganization({
  /// User auth token
  required final pulumi.Input<String> token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'token': token};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(token: pulumi.decodeInput(map['token'], pulumi.decodeString));
  }
}

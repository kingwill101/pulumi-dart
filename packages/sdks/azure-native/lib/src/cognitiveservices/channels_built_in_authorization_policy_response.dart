// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a built-in authorization policy specific to Azure Bot Service/Channels authentication.
class const ChannelsBuiltInAuthorizationPolicyResponse({
  /// Authorization scheme type.
  /// Expected value is 'Channels'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(type: pulumi.decodeInput(map['type'], pulumi.decodeString));
  }
}

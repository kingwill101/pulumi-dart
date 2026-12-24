// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkPolicyInternetAccess({
  /// True if the service is enabled; false otherwise.
  required final pulumi.Input<bool> enabled,

  /// State of the service. New values may be added to this enum when appropriate.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'state': state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}

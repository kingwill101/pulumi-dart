// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkPolicyInternetAccess({
  /// True if the service is enabled; false otherwise.
  final pulumi.Input<bool?>? enabled,

  /// (Output)
  /// State of the service. New values may be added to this enum when appropriate.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled, 'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}

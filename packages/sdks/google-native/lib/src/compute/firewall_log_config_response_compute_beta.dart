// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The available logging options for a firewall rule.
class const FirewallLogConfigResponseComputeBeta({
  /// This field denotes whether to enable logging for a particular firewall rule.
  required final pulumi.Input<bool> enable,

  /// This field can only be specified for a particular firewall rule if logging is enabled for that rule. This field denotes whether to include or exclude metadata for firewall logs.
  required final pulumi.Input<String> metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enable': enable, 'metadata': metadata};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeInput(map['enable'], pulumi.decodeBool),
      metadata: pulumi.decodeInput(map['metadata'], pulumi.decodeString),
    );
  }
}

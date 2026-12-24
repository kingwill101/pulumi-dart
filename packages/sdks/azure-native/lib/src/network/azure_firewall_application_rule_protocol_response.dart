// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the application rule protocol.
class const AzureFirewallApplicationRuleProtocolResponse({
  /// Port number for the protocol, cannot be greater than 64000. This field is optional.
  final pulumi.Input<int?>? port,

  /// Protocol type.
  final pulumi.Input<String?>? protocolType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'port': ?port, 'protocolType': ?protocolType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      protocolType: pulumi.decodeOptionalInput(
        map['protocolType'],
        pulumi.decodeString,
      ),
    );
  }
}

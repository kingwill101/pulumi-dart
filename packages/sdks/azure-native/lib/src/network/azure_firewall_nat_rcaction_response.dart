// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AzureFirewall NAT Rule Collection Action.
class const AzureFirewallNatRCActionResponse({
  /// The type of action.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}

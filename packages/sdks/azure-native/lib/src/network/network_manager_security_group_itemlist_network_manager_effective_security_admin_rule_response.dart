// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network manager security group item.
class const NetworkManagerSecurityGroupItemlistNetworkManagerEffectiveSecurityAdminRuleResponse({
  /// Network manager group Id.
  final pulumi.Input<String?>? networkGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'networkGroupId': ?networkGroupId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkGroupId: pulumi.decodeOptionalInput(
        map['networkGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}

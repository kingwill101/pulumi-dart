// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An object for an IP range that will be allowed access.
class const NetworkRuleSetIpRuleResponse({
  /// The network action for the IP mask.
  required final pulumi.Input<String> action,

  /// The readable name of the IP rule.
  final pulumi.Input<String?>? filterName,

  /// The CIDR block defining the IP range.
  final pulumi.Input<String?>? ipMask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'filterName': ?filterName,
      'ipMask': ?ipMask,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      filterName: pulumi.decodeOptionalInput(
        map['filterName'],
        pulumi.decodeString,
      ),
      ipMask: pulumi.decodeOptionalInput(map['ipMask'], pulumi.decodeString),
    );
  }
}

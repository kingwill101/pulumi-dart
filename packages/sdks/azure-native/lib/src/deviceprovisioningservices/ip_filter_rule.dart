// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_filter_action_type.dart';
import 'ip_filter_target_type.dart';

/// The IP filter rules for a provisioning Service.
class const IpFilterRule({
  /// The desired action for requests captured by this rule.
  required final pulumi.Input<IpFilterActionType> action,

  /// The name of the IP filter rule.
  required final pulumi.Input<String> filterName,

  /// A string that contains the IP address range in CIDR notation for the rule.
  required final pulumi.Input<String> ipMask,

  /// Target for requests captured by this rule.
  final pulumi.Input<IpFilterTargetType?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': pulumi.Input.mapInputValue<IpFilterActionType, String>(
        action,
        (value) => value.wireValue,
      ),
      'filterName': filterName,
      'ipMask': ipMask,
      'target': ?pulumi.Input.mapOptionalInputValue<IpFilterTargetType, String>(
        target,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeEnumInput(
        map['action'],
        IpFilterActionType.fromValue,
      ),
      filterName: pulumi.decodeInput(map['filterName'], pulumi.decodeString),
      ipMask: pulumi.decodeInput(map['ipMask'], pulumi.decodeString),
      target: pulumi.decodeEnumOptionalInput(
        map['target'],
        IpFilterTargetType.fromValue,
      ),
    );
  }
}

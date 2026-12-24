// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iprule.dart';

class const BastionHostPropertiesFormatNetworkAcls({
  /// Sets the IP ACL rules for Developer Bastion Host.
  final pulumi.Input<List<IPRule>?>? ipRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<IPRule>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) => pulumi.Input.encodeList<IPRule, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeObjectList(value, IPRule.fromMap),
      ),
    );
  }
}

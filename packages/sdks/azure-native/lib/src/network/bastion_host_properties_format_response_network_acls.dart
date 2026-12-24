// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iprule_response.dart';

class const BastionHostPropertiesFormatResponseNetworkAcls({
  /// Sets the IP ACL rules for Developer Bastion Host.
  final pulumi.Input<List<IPRuleResponse>?>? ipRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<IPRuleResponse>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) =>
                pulumi.Input.encodeList<IPRuleResponse, Map<String, dynamic>>(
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
        (value) => pulumi.decodeObjectList(value, IPRuleResponse.fromMap),
      ),
    );
  }
}

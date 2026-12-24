// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRouteFilterRule({
  /// The access type of the rule
  required final pulumi.Input<String> access,

  /// The collection for bgp community values.
  required final pulumi.Input<List<String>> communities,

  /// The Name of this Route Filter.
  required final pulumi.Input<String> name,

  /// The Route Filter Rule Type.
  required final pulumi.Input<String> ruleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': access,
      'communities': communities,
      'name': name,
      'ruleType': ruleType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeInput(map['access'], pulumi.decodeString),
      communities: pulumi.decodeInput(
        map['communities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
    );
  }
}

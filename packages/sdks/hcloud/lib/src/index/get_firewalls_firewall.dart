// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewalls_firewall_apply_to.dart';
import 'get_firewalls_firewall_rule.dart';

class const GetFirewallsFirewall({
  final pulumi.Input<List<GetFirewallsFirewallApplyTo>?>? applyTos,
  final pulumi.Input<int?>? id,
  final pulumi.Input<Map<String, String>?>? labels,
  required final pulumi.Input<String> name,
  final pulumi.Input<List<GetFirewallsFirewallRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyTos':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetFirewallsFirewallApplyTo>,
            List<Map<String, dynamic>>
          >(
            applyTos,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallsFirewallApplyTo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'labels': ?labels,
      'name': name,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetFirewallsFirewallRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallsFirewallRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyTos: pulumi.decodeOptionalInput(
        map['applyTos'],
        (value) =>
            pulumi.decodeObjectList(value, GetFirewallsFirewallApplyTo.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeInt),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, GetFirewallsFirewallRule.fromMap),
      ),
    );
  }
}

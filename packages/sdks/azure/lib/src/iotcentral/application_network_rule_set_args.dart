// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_network_rule_set_ip_rule.dart';

/// {@template pulumi_iotcentral_application_network_rule_set_application_network_rule_set_args_doc}
/// The set of arguments for ApplicationNetworkRuleSet.
/// {@endtemplate}
/// {@macro pulumi_iotcentral_application_network_rule_set_application_network_rule_set_args_doc}
class const ApplicationNetworkRuleSetArgs({
  /// Whether these IP Rules apply for device connectivity to IoT Hub and Device Provisioning Service associated with this IoT Central Application. Possible values are `true`, `false`. Defaults to `true`
  final pulumi.Input<bool?>? applyToDevice,

  /// Specifies the default action for the IoT Central Application Network Rule Set. Possible values are `Allow` and `Deny`. Defaults to `Deny`.
  final pulumi.Input<String?>? defaultAction,

  /// The ID of the IoT Central Application. Changing this forces a new resource to be created.
  required final pulumi.Input<String> iotcentralApplicationId,

  /// One or more `ipRule` blocks as defined below.
  final pulumi.Input<List<ApplicationNetworkRuleSetIpRule>?>? ipRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyToDevice': ?applyToDevice,
      'defaultAction': ?defaultAction,
      'iotcentralApplicationId': iotcentralApplicationId,
      'ipRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationNetworkRuleSetIpRule>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationNetworkRuleSetIpRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyToDevice: pulumi.decodeOptionalInput(
        map['applyToDevice'],
        pulumi.decodeBool,
      ),
      defaultAction: pulumi.decodeOptionalInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      iotcentralApplicationId: pulumi.decodeInput(
        map['iotcentralApplicationId'],
        pulumi.decodeString,
      ),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationNetworkRuleSetIpRule.fromMap,
        ),
      ),
    );
  }
}

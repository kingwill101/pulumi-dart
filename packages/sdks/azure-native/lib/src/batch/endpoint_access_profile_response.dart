// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iprule_response.dart';

/// Network access profile for Batch endpoint.
class const EndpointAccessProfileResponse({
  /// Default action for endpoint access. It is only applicable when publicNetworkAccess is enabled.
  required final pulumi.Input<String> defaultAction,

  /// Array of IP ranges to filter client IP address.
  final pulumi.Input<List<IPRuleResponse>?>? ipRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction': defaultAction,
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
      defaultAction: pulumi.decodeInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeObjectList(value, IPRuleResponse.fromMap),
      ),
    );
  }
}

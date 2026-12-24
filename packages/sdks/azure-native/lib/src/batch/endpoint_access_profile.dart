// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_access_default_action.dart';
import 'iprule.dart';

/// Network access profile for Batch endpoint.
class const EndpointAccessProfile({
  /// Default action for endpoint access. It is only applicable when publicNetworkAccess is enabled.
  required final pulumi.Input<EndpointAccessDefaultAction> defaultAction,

  /// Array of IP ranges to filter client IP address.
  final pulumi.Input<List<IPRule>?>? ipRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction':
          pulumi.Input.mapInputValue<EndpointAccessDefaultAction, String>(
            defaultAction,
            (value) => value.wireValue,
          ),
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
      defaultAction: pulumi.decodeEnumInput(
        map['defaultAction'],
        EndpointAccessDefaultAction.fromValue,
      ),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeObjectList(value, IPRule.fromMap),
      ),
    );
  }
}

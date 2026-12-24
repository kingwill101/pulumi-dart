// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'object_replication_policy_filter_response.dart';

/// The replication policy rule between two containers.
class const ObjectReplicationPolicyRuleResponse({
  /// Required. Destination container name.
  required final pulumi.Input<String> destinationContainer,

  /// Optional. An object that defines the filter set.
  final pulumi.Input<ObjectReplicationPolicyFilterResponse?>? filters,

  /// Rule Id is auto-generated for each new rule on destination account. It is required for put policy on source account.
  final pulumi.Input<String?>? ruleId,

  /// Required. Source container name.
  required final pulumi.Input<String> sourceContainer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationContainer': destinationContainer,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            ObjectReplicationPolicyFilterResponse,
            Map<String, dynamic>
          >(filters, (value) => value.toMap()),
      'ruleId': ?ruleId,
      'sourceContainer': sourceContainer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationContainer: pulumi.decodeInput(
        map['destinationContainer'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptionalObjectInput(
        map['filters'],
        ObjectReplicationPolicyFilterResponse.fromMap,
      ),
      ruleId: pulumi.decodeOptionalInput(map['ruleId'], pulumi.decodeString),
      sourceContainer: pulumi.decodeInput(
        map['sourceContainer'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_resource_rule_response.dart';
import 'principal_definition_response.dart';
import 'state_store_resource_rule_response.dart';

/// AuthorizationConfig Rule Properties
class const AuthorizationRuleResponse({
  /// Give access to Broker methods and topics.
  required final pulumi.Input<List<BrokerResourceRuleResponse>> brokerResources,

  /// Give access to clients based on the following properties.
  required final pulumi.Input<PrincipalDefinitionResponse> principals,

  /// Give access to state store resources.
  final pulumi.Input<List<StateStoreResourceRuleResponse>?>?
  stateStoreResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'brokerResources':
          pulumi.Input.mapInputValue<
            List<BrokerResourceRuleResponse>,
            List<Map<String, dynamic>>
          >(
            brokerResources,
            (value) =>
                pulumi.Input.encodeList<
                  BrokerResourceRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'principals':
          pulumi.Input.mapInputValue<
            PrincipalDefinitionResponse,
            Map<String, dynamic>
          >(principals, (value) => value.toMap()),
      'stateStoreResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<StateStoreResourceRuleResponse>,
            List<Map<String, dynamic>>
          >(
            stateStoreResources,
            (value) =>
                pulumi.Input.encodeList<
                  StateStoreResourceRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      brokerResources: pulumi.decodeInput(
        map['brokerResources'],
        (value) =>
            pulumi.decodeObjectList(value, BrokerResourceRuleResponse.fromMap),
      ),
      principals: pulumi.decodeObjectInput(
        map['principals'],
        PrincipalDefinitionResponse.fromMap,
      ),
      stateStoreResources: pulumi.decodeOptionalInput(
        map['stateStoreResources'],
        (value) => pulumi.decodeObjectList(
          value,
          StateStoreResourceRuleResponse.fromMap,
        ),
      ),
    );
  }
}

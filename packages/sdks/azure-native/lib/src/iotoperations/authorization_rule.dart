// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_resource_rule.dart';
import 'principal_definition.dart';
import 'state_store_resource_rule.dart';

/// AuthorizationConfig Rule Properties
class const AuthorizationRule({
  /// Give access to Broker methods and topics.
  required final pulumi.Input<List<BrokerResourceRule>> brokerResources,

  /// Give access to clients based on the following properties.
  required final pulumi.Input<PrincipalDefinition> principals,

  /// Give access to state store resources.
  final pulumi.Input<List<StateStoreResourceRule>?>? stateStoreResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'brokerResources':
          pulumi.Input.mapInputValue<
            List<BrokerResourceRule>,
            List<Map<String, dynamic>>
          >(
            brokerResources,
            (value) =>
                pulumi.Input.encodeList<
                  BrokerResourceRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'principals':
          pulumi.Input.mapInputValue<PrincipalDefinition, Map<String, dynamic>>(
            principals,
            (value) => value.toMap(),
          ),
      'stateStoreResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<StateStoreResourceRule>,
            List<Map<String, dynamic>>
          >(
            stateStoreResources,
            (value) =>
                pulumi.Input.encodeList<
                  StateStoreResourceRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      brokerResources: pulumi.decodeInput(
        map['brokerResources'],
        (value) => pulumi.decodeObjectList(value, BrokerResourceRule.fromMap),
      ),
      principals: pulumi.decodeObjectInput(
        map['principals'],
        PrincipalDefinition.fromMap,
      ),
      stateStoreResources: pulumi.decodeOptionalInput(
        map['stateStoreResources'],
        (value) =>
            pulumi.decodeObjectList(value, StateStoreResourceRule.fromMap),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'principal_definition.dart';
import 'resource_info_definition.dart';

/// BasicRules of AuthorizationConfig Polar rules are not supported
class const AuthorizationBasicRule({
  /// This subfield defines the broker resources that the Basic Rule is applied on.
  required final pulumi.Input<List<ResourceInfoDefinition>> brokerResources,

  /// This subfield defines the identities that represent the clients.
  required final pulumi.Input<PrincipalDefinition> principals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'brokerResources':
          pulumi.Input.mapInputValue<
            List<ResourceInfoDefinition>,
            List<Map<String, dynamic>>
          >(
            brokerResources,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceInfoDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'principals':
          pulumi.Input.mapInputValue<PrincipalDefinition, Map<String, dynamic>>(
            principals,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      brokerResources: pulumi.decodeInput(
        map['brokerResources'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceInfoDefinition.fromMap),
      ),
      principals: pulumi.decodeObjectInput(
        map['principals'],
        PrincipalDefinition.fromMap,
      ),
    );
  }
}

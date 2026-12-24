// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'principal_definition_response.dart';
import 'resource_info_definition_response.dart';

/// BasicRules of AuthorizationConfig Polar rules are not supported
class const AuthorizationBasicRuleResponse({
  /// This subfield defines the broker resources that the Basic Rule is applied on.
  required final pulumi.Input<List<ResourceInfoDefinitionResponse>>
  brokerResources,

  /// This subfield defines the identities that represent the clients.
  required final pulumi.Input<PrincipalDefinitionResponse> principals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'brokerResources':
          pulumi.Input.mapInputValue<
            List<ResourceInfoDefinitionResponse>,
            List<Map<String, dynamic>>
          >(
            brokerResources,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceInfoDefinitionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'principals':
          pulumi.Input.mapInputValue<
            PrincipalDefinitionResponse,
            Map<String, dynamic>
          >(principals, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      brokerResources: pulumi.decodeInput(
        map['brokerResources'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceInfoDefinitionResponse.fromMap,
        ),
      ),
      principals: pulumi.decodeObjectInput(
        map['principals'],
        PrincipalDefinitionResponse.fromMap,
      ),
    );
  }
}

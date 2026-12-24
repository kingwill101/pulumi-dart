// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'expanded_properties_response_principal.dart';
import 'expanded_properties_response_role_definition.dart';
import 'expanded_properties_response_scope.dart';

/// Expanded info of resource, role and principal
class const ExpandedPropertiesResponse({
  /// Details of the principal
  final pulumi.Input<ExpandedPropertiesResponsePrincipal?>? principal,

  /// Details of role definition
  final pulumi.Input<ExpandedPropertiesResponseRoleDefinition?>? roleDefinition,

  /// Details of the resource scope
  final pulumi.Input<ExpandedPropertiesResponseScope?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principal':
          ?pulumi.Input.mapOptionalInputValue<
            ExpandedPropertiesResponsePrincipal,
            Map<String, dynamic>
          >(principal, (value) => value.toMap()),
      'roleDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            ExpandedPropertiesResponseRoleDefinition,
            Map<String, dynamic>
          >(roleDefinition, (value) => value.toMap()),
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            ExpandedPropertiesResponseScope,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principal: pulumi.decodeOptionalObjectInput(
        map['principal'],
        ExpandedPropertiesResponsePrincipal.fromMap,
      ),
      roleDefinition: pulumi.decodeOptionalObjectInput(
        map['roleDefinition'],
        ExpandedPropertiesResponseRoleDefinition.fromMap,
      ),
      scope: pulumi.decodeOptionalObjectInput(
        map['scope'],
        ExpandedPropertiesResponseScope.fromMap,
      ),
    );
  }
}

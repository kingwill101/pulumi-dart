// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_properties_scope_response.dart';

/// Expanded info of resource scope
class const PolicyPropertiesResponse({
  /// Details of the resource scope
  required final pulumi.Input<PolicyPropertiesScopeResponse> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scope':
          pulumi.Input.mapInputValue<
            PolicyPropertiesScopeResponse,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scope: pulumi.decodeObjectInput(
        map['scope'],
        PolicyPropertiesScopeResponse.fromMap,
      ),
    );
  }
}

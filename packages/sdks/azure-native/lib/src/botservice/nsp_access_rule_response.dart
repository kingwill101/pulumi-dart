// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nsp_access_rule_properties_response.dart';

/// Information of Access Rule in a profile
class const NspAccessRuleResponse({
  /// Name of the access rule
  final pulumi.Input<String?>? name,

  /// Properties of Access Rule
  required final pulumi.Input<NspAccessRulePropertiesResponse> properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'properties':
          pulumi.Input.mapInputValue<
            NspAccessRulePropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        NspAccessRulePropertiesResponse.fromMap,
      ),
    );
  }
}

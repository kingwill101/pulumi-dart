// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_parameter_group_parameter.dart';

/// Result data returned by getParameterGroup.
class const GetParameterGroupResult({
  /// ARN of the parameter group.
  final String? arn,

  /// Description of the parameter group.
  final String? description,

  /// Engine version that the parameter group can be used with.
  final String? family,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Name of the parameter.
  final String? name,

  /// Set of user-defined MemoryDB parameters applied by the parameter group.
  final List<GetParameterGroupParameter>? parameters,
  final String? region,

  /// Map of tags assigned to the parameter group.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'family': ?family,
      'id': ?id,
      'name': ?name,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetParameterGroupParameter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      family: pulumi.decodeOptional(map['family'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectList(value, GetParameterGroupParameter.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

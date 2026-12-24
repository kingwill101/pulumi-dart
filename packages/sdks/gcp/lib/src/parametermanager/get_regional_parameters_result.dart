// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_regional_parameters_parameter.dart';

/// Result data returned by getRegionalParameters.
class const GetRegionalParametersResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,

  /// A list of regional parameters matching the filter. Structure is defined below.
  final List<GetRegionalParametersParameter>? parameters,

  /// The ID of the project in which the resource belongs.
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'location': ?location,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionalParametersParameter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionalParametersParameter.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}

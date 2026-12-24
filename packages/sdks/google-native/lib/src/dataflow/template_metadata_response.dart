// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_metadata_response.dart';

/// Metadata describing a template.
class const TemplateMetadataResponse({
  /// Optional. A description of the template.
  required final pulumi.Input<String> description,

  /// The name of the template.
  required final pulumi.Input<String> name,

  /// The parameters for the template.
  required final pulumi.Input<List<ParameterMetadataResponse>> parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'name': name,
      'parameters':
          pulumi.Input.mapInputValue<
            List<ParameterMetadataResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ParameterMetadataResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectList(value, ParameterMetadataResponse.fromMap),
      ),
    );
  }
}

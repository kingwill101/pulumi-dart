// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_contract_response.dart';
import 'parameter_example_contract_response.dart';

/// Operation request/response representation details.
class const RepresentationContractResponse({
  /// Specifies a registered or custom content type for this representation, e.g. application/xml.
  required final pulumi.Input<String> contentType,

  /// Exampled defined for the representation.
  final pulumi.Input<Map<String, ParameterExampleContractResponse>?>? examples,

  /// Collection of form parameters. Required if 'contentType' value is either 'application/x-www-form-urlencoded' or 'multipart/form-data'..
  final pulumi.Input<List<ParameterContractResponse>?>? formParameters,

  /// Schema identifier. Applicable only if 'contentType' value is neither 'application/x-www-form-urlencoded' nor 'multipart/form-data'.
  final pulumi.Input<String?>? schemaId,

  /// Type name defined by the schema. Applicable only if 'contentType' value is neither 'application/x-www-form-urlencoded' nor 'multipart/form-data'.
  final pulumi.Input<String?>? typeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': contentType,
      'examples':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterExampleContractResponse>,
            Map<String, Map<String, dynamic>>
          >(
            examples,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterExampleContractResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'formParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ParameterContractResponse>,
            List<Map<String, dynamic>>
          >(
            formParameters,
            (value) =>
                pulumi.Input.encodeList<
                  ParameterContractResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schemaId': ?schemaId,
      'typeName': ?typeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
      examples: pulumi.decodeOptionalInput(
        map['examples'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterExampleContractResponse.fromMap,
        ),
      ),
      formParameters: pulumi.decodeOptionalInput(
        map['formParameters'],
        (value) =>
            pulumi.decodeObjectList(value, ParameterContractResponse.fromMap),
      ),
      schemaId: pulumi.decodeOptionalInput(
        map['schemaId'],
        pulumi.decodeString,
      ),
      typeName: pulumi.decodeOptionalInput(
        map['typeName'],
        pulumi.decodeString,
      ),
    );
  }
}

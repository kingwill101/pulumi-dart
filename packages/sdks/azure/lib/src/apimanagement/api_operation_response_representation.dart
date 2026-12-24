// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_operation_response_representation_example.dart';
import 'api_operation_response_representation_form_parameter.dart';

class const ApiOperationResponseRepresentation({
  /// The Content Type of this representation, such as `application/json`.
  required final pulumi.Input<String> contentType,

  /// One or more `example` blocks as defined above.
  final pulumi.Input<List<ApiOperationResponseRepresentationExample>?>?
  examples,

  /// One or more `formParameter` block as defined above.
  ///
  /// &gt; **Note:** This is Required when `contentType` is set to `application/x-www-form-urlencoded` or `multipart/form-data`.
  final pulumi.Input<List<ApiOperationResponseRepresentationFormParameter>?>?
  formParameters,

  /// The ID of an API Management Schema which represents this Response.
  ///
  /// &gt; **Note:** This can only be specified when `contentType` is not set to `application/x-www-form-urlencoded` or `multipart/form-data`.
  final pulumi.Input<String?>? schemaId,

  /// The Type Name defined by the Schema.
  ///
  /// &gt; **Note:** This can only be specified when `contentType` is not set to `application/x-www-form-urlencoded` or `multipart/form-data`.
  final pulumi.Input<String?>? typeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': contentType,
      'examples':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiOperationResponseRepresentationExample>,
            List<Map<String, dynamic>>
          >(
            examples,
            (value) =>
                pulumi.Input.encodeList<
                  ApiOperationResponseRepresentationExample,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'formParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiOperationResponseRepresentationFormParameter>,
            List<Map<String, dynamic>>
          >(
            formParameters,
            (value) =>
                pulumi.Input.encodeList<
                  ApiOperationResponseRepresentationFormParameter,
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
        (value) => pulumi.decodeObjectList(
          value,
          ApiOperationResponseRepresentationExample.fromMap,
        ),
      ),
      formParameters: pulumi.decodeOptionalInput(
        map['formParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiOperationResponseRepresentationFormParameter.fromMap,
        ),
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

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_operation_request_header.dart';
import 'api_operation_request_query_parameter.dart';
import 'api_operation_request_representation.dart';

class const ApiOperationRequest({
  /// A description of the HTTP Request, which may include HTML tags.
  final pulumi.Input<String?>? description,

  /// One or more `header` blocks as defined above.
  final pulumi.Input<List<ApiOperationRequestHeader>?>? headers,

  /// One or more `queryParameter` blocks as defined above.
  final pulumi.Input<List<ApiOperationRequestQueryParameter>?>? queryParameters,

  /// One or more `representation` blocks as defined below.
  final pulumi.Input<List<ApiOperationRequestRepresentation>?>? representations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiOperationRequestHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  ApiOperationRequestHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiOperationRequestQueryParameter>,
            List<Map<String, dynamic>>
          >(
            queryParameters,
            (value) =>
                pulumi.Input.encodeList<
                  ApiOperationRequestQueryParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'representations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiOperationRequestRepresentation>,
            List<Map<String, dynamic>>
          >(
            representations,
            (value) =>
                pulumi.Input.encodeList<
                  ApiOperationRequestRepresentation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) =>
            pulumi.decodeObjectList(value, ApiOperationRequestHeader.fromMap),
      ),
      queryParameters: pulumi.decodeOptionalInput(
        map['queryParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiOperationRequestQueryParameter.fromMap,
        ),
      ),
      representations: pulumi.decodeOptionalInput(
        map['representations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiOperationRequestRepresentation.fromMap,
        ),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_operation_response_header.dart';
import 'api_operation_response_representation.dart';

class const ApiOperationResponse({
  /// A description of the HTTP Response, which may include HTML tags.
  final pulumi.Input<String?>? description,

  /// One or more `header` blocks as defined above.
  final pulumi.Input<List<ApiOperationResponseHeader>?>? headers,

  /// One or more `representation` blocks as defined above.
  final pulumi.Input<List<ApiOperationResponseRepresentation>?>?
  representations,

  /// The HTTP Status Code.
  required final pulumi.Input<int> statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiOperationResponseHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  ApiOperationResponseHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'representations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiOperationResponseRepresentation>,
            List<Map<String, dynamic>>
          >(
            representations,
            (value) =>
                pulumi.Input.encodeList<
                  ApiOperationResponseRepresentation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statusCode': statusCode,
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
            pulumi.decodeObjectList(value, ApiOperationResponseHeader.fromMap),
      ),
      representations: pulumi.decodeOptionalInput(
        map['representations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiOperationResponseRepresentation.fromMap,
        ),
      ),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeInt),
    );
  }
}

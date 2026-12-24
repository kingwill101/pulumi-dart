// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apigateway_api_config_file_response_apigateway_v1beta.dart';

/// An OpenAPI Specification Document describing an API.
class const ApigatewayApiConfigOpenApiDocumentResponseApigatewayV1beta({
  /// The OpenAPI Specification document file.
  required final pulumi.Input<ApigatewayApiConfigFileResponseApigatewayV1beta>
  document,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'document':
          pulumi.Input.mapInputValue<
            ApigatewayApiConfigFileResponseApigatewayV1beta,
            Map<String, dynamic>
          >(document, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      document: pulumi.decodeObjectInput(
        map['document'],
        ApigatewayApiConfigFileResponseApigatewayV1beta.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apigateway_api_config_file.dart';

/// An OpenAPI Specification Document describing an API.
class const ApigatewayApiConfigOpenApiDocument({
  /// The OpenAPI Specification document file.
  final pulumi.Input<ApigatewayApiConfigFile?>? document,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'document':
          ?pulumi.Input.mapOptionalInputValue<
            ApigatewayApiConfigFile,
            Map<String, dynamic>
          >(document, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      document: pulumi.decodeOptionalObjectInput(
        map['document'],
        ApigatewayApiConfigFile.fromMap,
      ),
    );
  }
}

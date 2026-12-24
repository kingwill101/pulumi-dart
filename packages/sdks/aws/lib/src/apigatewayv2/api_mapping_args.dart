// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigatewayv2_api_mapping_api_mapping_args_doc}
/// The set of arguments for ApiMapping.
/// {@endtemplate}
/// {@macro pulumi_apigatewayv2_api_mapping_api_mapping_args_doc}
class const ApiMappingArgs({
  /// API identifier.
  required final pulumi.Input<String> apiId,

  /// API mapping key. Refer to [REST API](https://docs.aws.amazon.com/apigateway/latest/developerguide/rest-api-mappings.html), [HTTP API](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-mappings.html) or [WebSocket API](https://docs.aws.amazon.com/apigateway/latest/developerguide/websocket-api-mappings.html).
  final pulumi.Input<String?>? apiMappingKey,

  /// Domain name. Use the `aws.apigatewayv2.DomainName` resource to configure a domain name.
  required final pulumi.Input<String> domainName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// API stage. Use the `aws.apigatewayv2.Stage` resource to configure an API stage.
  required final pulumi.Input<String> stage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'apiMappingKey': ?apiMappingKey,
      'domainName': domainName,
      'region': ?region,
      'stage': stage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      apiMappingKey: pulumi.decodeOptionalInput(
        map['apiMappingKey'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      stage: pulumi.decodeInput(map['stage'], pulumi.decodeString),
    );
  }
}

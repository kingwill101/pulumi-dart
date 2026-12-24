// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_tls_config.dart';

/// {@template pulumi_apigateway_integration_integration_args_doc}
/// The set of arguments for Integration.
/// {@endtemplate}
/// {@macro pulumi_apigateway_integration_integration_args_doc}
class const IntegrationArgs({
  /// List of cache key parameters for the integration.
  final pulumi.Input<List<String>?>? cacheKeyParameters,

  /// Integration's cache namespace.
  final pulumi.Input<String?>? cacheNamespace,

  /// ID of the VpcLink used for the integration. **Required** if `connectionType` is `VPC_LINK`
  final pulumi.Input<String?>? connectionId,

  /// Integration input's [connectionType](https://docs.aws.amazon.com/apigateway/api-reference/resource/integration/#connectionType). Valid values are `INTERNET` (default for connections through the public routable internet), and `VPC_LINK` (for private connections between API Gateway and a network load balancer in a VPC).
  final pulumi.Input<String?>? connectionType,

  /// How to handle request payload content type conversions. Supported values are `CONVERT_TO_BINARY` and `CONVERT_TO_TEXT`. If this property is not defined, the request payload will be passed through from the method request to integration request without modification, provided that the passthroughBehaviors is configured to support payload pass-through.
  final pulumi.Input<String?>? contentHandling,

  /// Credentials required for the integration. For `AWS` integrations, 2 options are available. To specify an IAM Role for Amazon API Gateway to assume, use the role's ARN. To require that the caller's identity be passed through from the request, specify the string `arn:aws:iam::\*:user/\*`.
  final pulumi.Input<String?>? credentials,

  /// HTTP method (`GET`, `POST`, `PUT`, `DELETE`, `HEAD`, `OPTION`, `ANY`) when calling the associated resource.
  required final pulumi.Input<String> httpMethod,

  /// Integration HTTP method (`GET`, `POST`, `PUT`, `DELETE`, `HEAD`, `OPTIONs`, `ANY`, `PATCH`) specifying how API Gateway will interact with the back end. **Required** if `type` is `AWS`, `AWS_PROXY`, `HTTP` or `HTTP_PROXY`. Not all methods are compatible with all `AWS` integrations. e.g., Lambda function [can only be invoked](https://github.com/awslabs/aws-apigateway-importer/issues/9#issuecomment-129651005) via `POST`.
  final pulumi.Input<String?>? integrationHttpMethod,

  /// ALB or NLB ARN to send the request to. Used for private integrations with VPC Link V2. When using VPC Link V2, this parameter specifies the load balancer ARN, while `uri` is used to set the Host header.
  final pulumi.Input<String?>? integrationTarget,

  /// Integration passthrough behavior (`WHEN_NO_MATCH`, `WHEN_NO_TEMPLATES`, `NEVER`).  **Required** if `requestTemplates` is used.
  final pulumi.Input<String?>? passthroughBehavior,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of request query string parameters and headers that should be passed to the backend responder. For example: `requestParameters = { "integration.request.header.X-Some-Other-Header" = "method.request.header.X-Some-Header" }`
  final pulumi.Input<Map<String, String>?>? requestParameters,

  /// Map of the integration's request templates.
  final pulumi.Input<Map<String, String>?>? requestTemplates,

  /// API resource ID.
  required final pulumi.Input<String> resourceId,

  /// Response transfer mode of the integration. Valid values are `BUFFERED` and `STREAM`. Default to `BUFFERED`. Once set, setting the value to `BUFFERED` requires explicitly specifying `BUFFERED`, rather than removing this argument.
  final pulumi.Input<String?>? responseTransferMode,

  /// ID of the associated REST API.
  required final pulumi.Input<dynamic> restApi,

  /// Custom timeout in milliseconds. The minimum value is 50. The maximum value is 300,000 when `responseTransferMode` is `BUFFERED`, and 900,000 when `responseTransferMode` is `STREAM`. The default value is 29,000 milliseconds. You need to raise a [Service Quota Ticket](https://docs.aws.amazon.com/general/latest/gr/aws_service_limits.html) to increase time beyond 29,000 milliseconds for `BUFFERED` mode.
  final pulumi.Input<int?>? timeoutMilliseconds,

  /// TLS configuration. See below.
  final pulumi.Input<IntegrationTlsConfig?>? tlsConfig,

  /// Integration input's [type](https://docs.aws.amazon.com/apigateway/api-reference/resource/integration/). Valid values are `HTTP` (for HTTP backends), `MOCK` (not calling any real backend), `AWS` (for AWS services), `AWS_PROXY` (for Lambda proxy integration) and `HTTP_PROXY` (for HTTP proxy integration). An `HTTP` or `HTTP_PROXY` integration with a `connectionType` of `VPC_LINK` is referred to as a private integration and uses a VpcLink to connect API Gateway to a network load balancer of a VPC.
  required final pulumi.Input<String> type,

  /// Input's URI. **Required** if `type` is `AWS`, `AWS_PROXY`, `HTTP` or `HTTP_PROXY`. For HTTP integrations, the URI must be a fully formed, encoded HTTP(S) URL according to the RFC-3986 specification . For AWS integrations, the URI should be of the form `arn:aws:apigateway:{region}:{subdomain.service|service}:{path|action}/{service_api}`. `region`, `subdomain` and `service` are used to determine the right endpoint. e.g., `arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:123456789012:function:my-func/invocations`. For private integrations, the URI parameter is not used for routing requests to your endpoint, but is used for setting the Host header and for certificate validation.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheKeyParameters': ?cacheKeyParameters,
      'cacheNamespace': ?cacheNamespace,
      'connectionId': ?connectionId,
      'connectionType': ?connectionType,
      'contentHandling': ?contentHandling,
      'credentials': ?credentials,
      'httpMethod': httpMethod,
      'integrationHttpMethod': ?integrationHttpMethod,
      'integrationTarget': ?integrationTarget,
      'passthroughBehavior': ?passthroughBehavior,
      'region': ?region,
      'requestParameters': ?requestParameters,
      'requestTemplates': ?requestTemplates,
      'resourceId': resourceId,
      'responseTransferMode': ?responseTransferMode,
      'restApi': restApi,
      'timeoutMilliseconds': ?timeoutMilliseconds,
      'tlsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationTlsConfig,
            Map<String, dynamic>
          >(tlsConfig, (value) => value.toMap()),
      'type': type,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheKeyParameters: pulumi.decodeOptionalInput(
        map['cacheKeyParameters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cacheNamespace: pulumi.decodeOptionalInput(
        map['cacheNamespace'],
        pulumi.decodeString,
      ),
      connectionId: pulumi.decodeOptionalInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      connectionType: pulumi.decodeOptionalInput(
        map['connectionType'],
        pulumi.decodeString,
      ),
      contentHandling: pulumi.decodeOptionalInput(
        map['contentHandling'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeOptionalInput(
        map['credentials'],
        pulumi.decodeString,
      ),
      httpMethod: pulumi.decodeInput(map['httpMethod'], pulumi.decodeString),
      integrationHttpMethod: pulumi.decodeOptionalInput(
        map['integrationHttpMethod'],
        pulumi.decodeString,
      ),
      integrationTarget: pulumi.decodeOptionalInput(
        map['integrationTarget'],
        pulumi.decodeString,
      ),
      passthroughBehavior: pulumi.decodeOptionalInput(
        map['passthroughBehavior'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      requestParameters: pulumi.decodeOptionalInput(
        map['requestParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      requestTemplates: pulumi.decodeOptionalInput(
        map['requestTemplates'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      responseTransferMode: pulumi.decodeOptionalInput(
        map['responseTransferMode'],
        pulumi.decodeString,
      ),
      restApi: pulumi.decodeInput(map['restApi'], (value) => value),
      timeoutMilliseconds: pulumi.decodeOptionalInput(
        map['timeoutMilliseconds'],
        pulumi.decodeInt,
      ),
      tlsConfig: pulumi.decodeOptionalObjectInput(
        map['tlsConfig'],
        IntegrationTlsConfig.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}

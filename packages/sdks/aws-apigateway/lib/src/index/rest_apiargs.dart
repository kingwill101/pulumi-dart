// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apikey_source.dart';
import 'request_validator.dart';
import 'route.dart';
import 'swagger_gateway_response.dart';

import 'package:pulumi_aws/s3.dart' as pulumi_aws_s3;

/// {@template pulumi_index_rest_apiargs_doc}
/// The set of arguments for RestAPI.
/// {@endtemplate}
/// {@macro pulumi_index_rest_apiargs_doc}
class const RestAPIArgs({
  /// The source for the apikey. This can either be a HEADER or AUTHORIZER. If `apiKeyRequired` is
  /// set to true on a route, and this is not defined the value will default to HEADER.
  final pulumi.Input<APIKeySource?>? apiKeySource,

  /// List of binary media types supported by the REST API. By default, the REST API supports only UTF-8-encoded text payloads.
  /// If importing an OpenAPI specification via the body argument, this corresponds to the x-amazon-apigateway-binary-media-types extension.
  /// If the argument value is provided and is different than the OpenAPI value, the argument value will override the OpenAPI value.
  final pulumi.Input<List<String>?>? binaryMediaTypes,

  /// Description of the REST API.
  final pulumi.Input<String?>? description,

  /// Whether clients can invoke your API by using the default execute-api endpoint. By default, clients can invoke
  /// your API with the default https://{api_id}.execute-api.{region}.amazonaws.com endpoint. To require that
  /// clients use a custom domain name to invoke your API, disable the default endpoint. Defaults to false.
  final pulumi.Input<bool?>? disableExecuteApiEndpoint,

  /// Define custom gateway responses for the API. This can be used to properly enable
  /// CORS for Lambda Authorizers.
  final pulumi.Input<Map<String, SwaggerGatewayResponse>?>? gatewayResponses,

  /// Request Validator specifies the validator to use at the API level. Note method level validators
  /// override this.
  final pulumi.Input<RequestValidator?>? requestValidator,

  /// Routes to use to initialize the APIGateway.  These will be used to create the Swagger
  /// specification for the API.
  ///
  /// Either `swaggerString` or `routes` must be specified.
  final pulumi.Input<List<Route>?>? routes,

  /// The stage name for your API. This will get added as a base path to your API url.
  final pulumi.Input<String?>? stageName,

  /// Bucket to use for placing resources for static resources.  If not provided a default one will
  /// be created on your behalf if any `StaticRoute`s are provided.
  final pulumi.Input<pulumi_aws_s3.Bucket?>? staticRoutesBucket,

  /// A Swagger specification already in string form to use to initialize the APIGateway.  Note
  /// that you must manually provide permission for any route targets to be invoked by API Gateway
  /// when using `swaggerString`.
  ///
  /// Either `swaggerString` or `routes` must be specified.
  final pulumi.Input<String?>? swaggerString,

  /// 'Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present,
  /// tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeySource': ?pulumi.Input.mapOptionalInputValue<APIKeySource, String>(
        apiKeySource,
        (value) => value.wireValue,
      ),
      'binaryMediaTypes': ?binaryMediaTypes,
      'description': ?description,
      'disableExecuteApiEndpoint': ?disableExecuteApiEndpoint,
      'gatewayResponses':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, SwaggerGatewayResponse>,
            Map<String, Map<String, dynamic>>
          >(
            gatewayResponses,
            (value) =>
                pulumi.Input.encodeMapValues<
                  SwaggerGatewayResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestValidator':
          ?pulumi.Input.mapOptionalInputValue<RequestValidator, String>(
            requestValidator,
            (value) => value.wireValue,
          ),
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<Route>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) => pulumi.Input.encodeList<Route, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'stageName': ?stageName,
      'staticRoutesBucket': ?staticRoutesBucket,
      'swaggerString': ?swaggerString,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeySource: pulumi.decodeEnumOptionalInput(
        map['apiKeySource'],
        APIKeySource.fromValue,
      ),
      binaryMediaTypes: pulumi.decodeOptionalInput(
        map['binaryMediaTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disableExecuteApiEndpoint: pulumi.decodeOptionalInput(
        map['disableExecuteApiEndpoint'],
        pulumi.decodeBool,
      ),
      gatewayResponses: pulumi.decodeOptionalInput(
        map['gatewayResponses'],
        (value) =>
            pulumi.decodeObjectMap(value, SwaggerGatewayResponse.fromMap),
      ),
      requestValidator: pulumi.decodeEnumOptionalInput(
        map['requestValidator'],
        RequestValidator.fromValue,
      ),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, Route.fromMap),
      ),
      stageName: pulumi.decodeOptionalInput(
        map['stageName'],
        pulumi.decodeString,
      ),
      staticRoutesBucket: pulumi.decodeOptionalInput(
        map['staticRoutesBucket'],
        (value) => value as pulumi_aws_s3.Bucket,
      ),
      swaggerString: pulumi.decodeOptionalInput(
        map['swaggerString'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

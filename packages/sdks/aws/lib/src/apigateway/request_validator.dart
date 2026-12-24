import 'package:pulumi/pulumi.dart' as pulumi;

import 'request_validator_args.dart';
import 'request_validator_state.dart';

/// Manages an API Gateway Request Validator.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.apigateway.RequestValidator("example", {
///     name: "example",
///     restApi: exampleAwsApiGatewayRestApi.id,
///     validateRequestBody: true,
///     validateRequestParameters: true,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.apigateway.RequestValidator("example",
///     name="example",
///     rest_api=example_aws_api_gateway_rest_api["id"],
///     validate_request_body=True,
///     validate_request_parameters=True)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.ApiGateway.RequestValidator("example", new()
///     {
///         Name = "example",
///         RestApi = exampleAwsApiGatewayRestApi.Id,
///         ValidateRequestBody = true,
///         ValidateRequestParameters = true,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/apigateway"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := apigateway.NewRequestValidator(ctx, "example", &apigateway.RequestValidatorArgs{
/// 			Name:                      pulumi.String("example"),
/// 			RestApi:                   pulumi.Any(exampleAwsApiGatewayRestApi.Id),
/// 			ValidateRequestBody:       pulumi.Bool(true),
/// 			ValidateRequestParameters: pulumi.Bool(true),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		return nil
/// 	})
/// }
/// ```
/// ```hcl
/// terraform {
///   required_providers {
///     aws = {
///       source = "pulumi/aws"
///     }
///   }
/// }
///
/// resource "aws_apigateway_request_validator" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                        = "example"
///   rest_api                    = exampleAwsApiGatewayRestApi.id
///   validate_request_body       = true
///   validate_request_parameters = true
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.apigateway.RequestValidator;
/// import com.pulumi.aws.apigateway.RequestValidatorArgs;
/// import java.util.ArrayList;
/// import java.util.Arrays;
/// import java.util.Map;
/// import java.io.File;
/// import java.nio.file.Files;
/// import java.nio.file.Paths;
///
/// public class App {
///     public static void main(String[] args) {
///         Pulumi.run(App::stack);
///     }
///
///     public static void stack(Context ctx) {
///         var example = new RequestValidator("example", RequestValidatorArgs.builder()
///             .name("example")
///             .restApi(exampleAwsApiGatewayRestApi.get("id"))
///             .validateRequestBody(true)
///             .validateRequestParameters(true)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:apigateway:RequestValidator
///     properties:
///       name: example
///       restApi: ${exampleAwsApiGatewayRestApi.id}
///       validateRequestBody: true
///       validateRequestParameters: true
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import `aws.apigateway.RequestValidator` using `REST-API-ID/REQUEST-VALIDATOR-ID`. For example:
///
/// ```sh
/// $ pulumi import aws:apigateway/requestValidator:RequestValidator example 12345abcde/67890fghij
/// ```
class RequestValidator extends pulumi.CustomResource {
  /// Name of the request validator
  late final pulumi.Output<String> name;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// ID of the associated Rest API
  late final pulumi.Output<String> restApi;

  /// Boolean whether to validate request body. Defaults to `false`.
  late final pulumi.Output<bool?> validateRequestBody;

  /// Boolean whether to validate request parameters. Defaults to `false`.
  late final pulumi.Output<bool?> validateRequestParameters;

  /// Creates a new [RequestValidator].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [RequestValidator]. {@macro pulumi_apigateway_request_validator_request_validator_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  RequestValidator(
    String name, {
    RequestValidatorArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:apigateway/requestValidator:RequestValidator',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    this.name = registerOutput<String>('name');
    region = registerOutput<String>('region');
    restApi = registerOutput<String>('restApi');
    validateRequestBody = registerOutput<bool?>('validateRequestBody');
    validateRequestParameters = registerOutput<bool?>(
      'validateRequestParameters',
    );
  }

  /// Gets an existing [RequestValidator] resource's state with the given [name] and [id].
  static RequestValidator get(
    String name,
    pulumi.Input<String> id, {
    RequestValidatorState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return RequestValidator._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  RequestValidator._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:apigateway/requestValidator:RequestValidator',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    this.name = registerOutput<String>('name');
    region = registerOutput<String>('region');
    restApi = registerOutput<String>('restApi');
    validateRequestBody = registerOutput<bool?>('validateRequestBody');
    validateRequestParameters = registerOutput<bool?>(
      'validateRequestParameters',
    );
  }

  /// Creates a typed reference to an existing [RequestValidator] resource.
  RequestValidator.reference(String urn)
    : super(
        'aws:apigateway/requestValidator:RequestValidator',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    name = registerOutput<String>('name');
    region = registerOutput<String>('region');
    restApi = registerOutput<String>('restApi');
    validateRequestBody = registerOutput<bool?>('validateRequestBody');
    validateRequestParameters = registerOutput<bool?>(
      'validateRequestParameters',
    );
  }
}

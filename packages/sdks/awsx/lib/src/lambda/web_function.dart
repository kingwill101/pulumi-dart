import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_function_args.dart';

import 'package:pulumi_aws/cloudwatch.dart' as pulumi_aws_cloudwatch;

/// # Web functions
///
/// A Lambda Web Function runs a Node.js web application. `WebFunction` creates the function and its current immutable revision. Use a `WebFunctionEndpoint` to give the revision an HTTPS URL.
///
/// The component uses the [AWS](https://www.pulumi.com/registry/packages/aws/) and [AWS Cloud Control](https://www.pulumi.com/registry/packages/aws-native/) providers. Configure both providers to use the same AWS account. The AWS Cloud Control provider selects the function's home Region.
///
/// ## Example usage
///
/// ### Web application
///
/// The application must start an HTTP server at the host and port in `AWS_LAMBDA_HTTP_ENDPOINT`. Package the application and its dependencies in `./app`. The example selects the Node.js 24 runtime, which loads `index.js` from the package root by default.
///
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as awsx from "@pulumi/awsx";
///
/// const app = new awsx.lambda.WebFunction("app", {
///     runtime: awsx.lambda.WebFunctionRuntime.NodeJS24X,
///     code: {
///         archive: new pulumi.asset.FileArchive("./app"),
///     },
/// });
/// const endpoint = new awsx.lambda.WebFunctionEndpoint("endpoint", {
///     functionName: app.functionName,
///     authType: awsx.lambda.WebFunctionAuthType.APPLICATION_MANAGED,
///     revisions: [{
///         revisionId: app.revisionId,
///     }],
/// });
/// export const domainName = endpoint.domainName;
/// ```
///
/// ```python
/// import pulumi
/// import pulumi_awsx as awsx
///
/// app = awsx.lambda_.WebFunction("app",
///     runtime=awsx.lambda_.WebFunctionRuntime.NODE_JS24_X,
///     code={
///         "archive": pulumi.FileArchive("./app"),
///     })
/// endpoint = awsx.lambda_.WebFunctionEndpoint("endpoint",
///     function_name=app.function_name,
///     auth_type=awsx.lambda_.WebFunctionAuthType.APPLICATIO_N_MANAGED,
///     revisions=[{
///         "revision_id": app.revision_id,
///     }])
/// pulumi.export("domainName", endpoint.domain_name)
/// ```
///
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-awsx/sdk/v3/go/awsx/lambda"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		app, err := lambda.NewWebFunction(ctx, "app", &lambda.WebFunctionArgs{
/// 			Runtime: lambda.WebFunctionRuntimeNodeJS24X,
/// 			Code: &lambda.WebFunctionCodeArgs{
/// 				Archive: pulumi.NewFileArchive("./app"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		endpoint, err := lambda.NewWebFunctionEndpoint(ctx, "endpoint", &lambda.WebFunctionEndpointArgs{
/// 			FunctionName: app.FunctionName,
/// 			AuthType:     lambda.WebFunctionAuthType_APPLICATION_MANAGED,
/// 			Revisions: lambda.WebFunctionRevisionWeightArray{
/// 				&lambda.WebFunctionRevisionWeightArgs{
/// 					RevisionId: app.RevisionId,
/// 				},
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		ctx.Export("domainName", endpoint.DomainName)
/// 		return nil
/// 	})
/// }
/// ```
///
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Awsx = Pulumi.Awsx;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var app = new Awsx.Lambda.WebFunction("app", new()
///     {
///         Runtime = Awsx.Lambda.WebFunctionRuntime.NodeJS24X,
///         Code = new Awsx.Lambda.Inputs.WebFunctionCodeArgs
///         {
///             Archive = new FileArchive("./app"),
///         },
///     });
///
///     var endpoint = new Awsx.Lambda.WebFunctionEndpoint("endpoint", new()
///     {
///         FunctionName = app.FunctionName,
///         AuthType = Awsx.Lambda.WebFunctionAuthType.APPLICATION_MANAGED,
///         Revisions = new[]
///         {
///             new Awsx.Lambda.Inputs.WebFunctionRevisionWeightArgs
///             {
///                 RevisionId = app.RevisionId,
///             },
///         },
///     });
///
///     return new Dictionary<string, object?>
///     {
///         ["domainName"] = endpoint.DomainName,
///     };
/// });
/// ```
///
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.awsx.lambda.WebFunction;
/// import com.pulumi.awsx.lambda.WebFunctionArgs;
/// import com.pulumi.awsx.lambda.inputs.WebFunctionCodeArgs;
/// import com.pulumi.awsx.lambda.WebFunctionEndpoint;
/// import com.pulumi.awsx.lambda.WebFunctionEndpointArgs;
/// import com.pulumi.awsx.lambda.inputs.WebFunctionRevisionWeightArgs;
/// import com.pulumi.asset.FileArchive;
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
///         var app = new WebFunction("app", WebFunctionArgs.builder()
///             .runtime(com.pulumi.awsx.lambda.enums.WebFunctionRuntime.NodeJS24X)
///             .code(WebFunctionCodeArgs.builder()
///                 .archive(new FileArchive("./app"))
///                 .build())
///             .build());
///
///         var endpoint = new WebFunctionEndpoint("endpoint", WebFunctionEndpointArgs.builder()
///             .functionName(app.functionName())
///             .authType(com.pulumi.awsx.lambda.enums.WebFunctionAuthType.APPLICATION_MANAGED)
///             .revisions(WebFunctionRevisionWeightArgs.builder()
///                 .revisionId(app.revisionId())
///                 .build())
///             .build());
///
///         ctx.export("domainName", endpoint.domainName());
///     }
/// }
/// ```
///
/// ```yaml
/// name: lambda-web-function
/// runtime: yaml
/// resources:
///   app:
///     type: awsx:lambda:WebFunction
///     properties:
///       runtime: nodejs24.x
///       code:
///         archive:
///           fn::fileArchive: ./app
///   endpoint:
///     type: awsx:lambda:WebFunctionEndpoint
///     properties:
///       functionName: ${app.functionName}
///       authType: ApplicationManaged
///       revisions:
///         - revisionId: ${app.revisionId}
/// outputs:
///   domainName: ${endpoint.domainName}
/// ```
///
///
///
/// The `domainName` output is a hostname without the `https://` scheme. Prepend `https://` when sending requests to the endpoint.
///
/// `ApplicationManaged` allows anyone to reach the application. The application must enforce its own access controls. For IAM authorization, set `authType` to `IamAuth` and grant callers permission to invoke the endpoint.
///
/// ### Configure a revision
///
/// Use `environmentVariables`, `timeoutSeconds`, and `maxConcurrencyPerEnvironment` to configure the revision. Set `runtime` to `nodejs-latest` to use the latest Node.js runtime selected by AWSX. An AWSX upgrade can change that runtime and publish a new revision. Set `AWS_LAMBDA_NODEJS_ENTRYPOINT` in `environmentVariables` if the application entry point is not `index.js`.
///
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as awsx from "@pulumi/awsx";
///
/// const app = new awsx.lambda.WebFunction("app", {
///     runtime: awsx.lambda.WebFunctionRuntime.NodeJS24X,
///     code: {
///         archive: new pulumi.asset.FileArchive("./app"),
///     },
///     timeoutSeconds: 60,
///     maxConcurrencyPerEnvironment: 32,
/// });
/// ```
///
/// ```python
/// import pulumi
/// import pulumi_awsx as awsx
///
/// app = awsx.lambda_.WebFunction("app",
///     runtime=awsx.lambda_.WebFunctionRuntime.NODE_JS24_X,
///     code={
///         "archive": pulumi.FileArchive("./app"),
///     },
///     timeout_seconds=float(60),
///     max_concurrency_per_environment=float(32))
/// ```
///
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-awsx/sdk/v3/go/awsx/lambda"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := lambda.NewWebFunction(ctx, "app", &lambda.WebFunctionArgs{
/// 			Runtime: lambda.WebFunctionRuntimeNodeJS24X,
/// 			Code: &lambda.WebFunctionCodeArgs{
/// 				Archive: pulumi.NewFileArchive("./app"),
/// 			},
/// 			TimeoutSeconds:               pulumi.Float64(60),
/// 			MaxConcurrencyPerEnvironment: pulumi.Float64(32),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		return nil
/// 	})
/// }
/// ```
///
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Awsx = Pulumi.Awsx;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var app = new Awsx.Lambda.WebFunction("app", new()
///     {
///         Runtime = Awsx.Lambda.WebFunctionRuntime.NodeJS24X,
///         Code = new Awsx.Lambda.Inputs.WebFunctionCodeArgs
///         {
///             Archive = new FileArchive("./app"),
///         },
///         TimeoutSeconds = 60.0,
///         MaxConcurrencyPerEnvironment = 32.0,
///     });
///
/// });
/// ```
///
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.awsx.lambda.WebFunction;
/// import com.pulumi.awsx.lambda.WebFunctionArgs;
/// import com.pulumi.awsx.lambda.inputs.WebFunctionCodeArgs;
/// import com.pulumi.asset.FileArchive;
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
///         var app = new WebFunction("app", WebFunctionArgs.builder()
///             .runtime(com.pulumi.awsx.lambda.enums.WebFunctionRuntime.NodeJS24X)
///             .code(WebFunctionCodeArgs.builder()
///                 .archive(new FileArchive("./app"))
///                 .build())
///             .timeoutSeconds(60.0)
///             .maxConcurrencyPerEnvironment(32.0)
///             .build());
///
///     }
/// }
/// ```
///
/// ```yaml
/// name: lambda-web-configured
/// runtime: yaml
/// resources:
///   app:
///     type: awsx:lambda:WebFunction
///     properties:
///       runtime: nodejs24.x
///       code:
///         archive:
///           fn::fileArchive: ./app
///       timeoutSeconds: 60
///       maxConcurrencyPerEnvironment: 32
/// ```
///
///
///
/// Pulumi tracks secret environment values as secrets, but AWS receives their resolved values. Authorized AWS users can read the function configuration.
///
/// ## Resources and revisions
///
/// AWSX stores the code archive in a versioned S3 bucket and creates a CloudWatch log group. By default, AWSX creates an execution role with permissions for the function's logs. Grant the role any permissions the application needs, or provide an existing role with `executionRoleArn`.
///
/// Changes to the code or revision configuration create a new revision. AWSX retains replaced revisions while the function exists; deleting the function deletes its revisions. The log group, the execution role AWSX creates, and the inline logging policy AWSX attaches (including on a role supplied with `executionRoleArn`) are retained when removed from the stack. The versioned code objects remain available until the code object is deleted. Plan for cleanup of retained resources when they are no longer needed.
///
/// The `revisionId` output identifies the current revision. An endpoint can route to that revision, an earlier revision, or both. See [WebFunctionEndpoint](../webfunctionendpoint/) for routing examples.
class WebFunction extends pulumi.ComponentResource {
  /// Execution role used by the current revision.
  late final pulumi.Output<String?> executionRoleArn;

  /// ARN of the function.
  late final pulumi.Output<String?> functionArn;

  /// Name of the function.
  late final pulumi.Output<String?> functionName;

  /// Central log group created in the home Region.
  late final pulumi.Output<pulumi_aws_cloudwatch.LogGroup?> logGroup;

  /// ARN of the current revision.
  late final pulumi.Output<String?> revisionArn;

  /// Identifier of the current revision. Pass it to an endpoint to route traffic explicitly.
  late final pulumi.Output<String?> revisionId;

  /// Creates a new [WebFunction].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [WebFunction]. {@macro pulumi_lambda_web_function_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  WebFunction(
    String name, {
    WebFunctionArgs? args,
    pulumi.ComponentResourceOptions? options,
  }) : super(
         'awsx:lambda:WebFunction',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.ComponentResourceOptions(version: '3.16.0').merge(options),
         remote: true,
       ) {
    executionRoleArn = registerOutput<String?>('executionRoleArn');
    functionArn = registerOutput<String?>('functionArn');
    functionName = registerOutput<String?>('functionName');
    logGroup = registerOutput<pulumi_aws_cloudwatch.LogGroup?>('logGroup');
    revisionArn = registerOutput<String?>('revisionArn');
    revisionId = registerOutput<String?>('revisionId');
  }
}

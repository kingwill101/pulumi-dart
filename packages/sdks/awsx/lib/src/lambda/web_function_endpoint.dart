import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_function_endpoint_args.dart';

/// # Web function endpoints
///
/// A `WebFunctionEndpoint` provides HTTPS access to a Lambda Web Function. The endpoint selects which published revisions receive requests. You can create separate endpoints for production and testing.
///
/// ## Example usage
///
/// ### Route to the current revision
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
/// name: lambda-web-endpoint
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
/// `ApplicationManaged` allows anyone to reach the application. The application must enforce its own access controls. Set `authType` to `IamAuth` to require AWS credentials and IAM permission to invoke the endpoint.
///
/// ### Canary deployment
///
/// An endpoint can split traffic between two revisions. This example sends 90% of requests to a previous revision and 10% to the current revision. Set `stableRevisionId` to a published revision ID of the same function before the update.
///
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as awsx from "@pulumi/awsx";
///
/// const config = new pulumi.Config();
/// const stableRevisionId = config.require("stableRevisionId");
/// const app = new awsx.lambda.WebFunction("app", {
///     runtime: awsx.lambda.WebFunctionRuntime.NodeJS24X,
///     code: {
///         archive: new pulumi.asset.FileArchive("./app"),
///     },
/// });
/// const test = new awsx.lambda.WebFunctionEndpoint("test", {
///     functionName: app.functionName,
///     authType: awsx.lambda.WebFunctionAuthType.APPLICATION_MANAGED,
///     revisions: [{
///         revisionId: app.revisionId,
///     }],
/// });
/// const production = new awsx.lambda.WebFunctionEndpoint("production", {
///     functionName: app.functionName,
///     authType: awsx.lambda.WebFunctionAuthType.APPLICATION_MANAGED,
///     revisions: [
///         {
///             revisionId: stableRevisionId,
///             weight: 90,
///         },
///         {
///             revisionId: app.revisionId,
///             weight: 10,
///         },
///     ],
/// });
/// export const testDomainName = test.domainName;
/// export const productionDomainName = production.domainName;
/// ```
///
/// ```python
/// import pulumi
/// import pulumi_awsx as awsx
///
/// config = pulumi.Config()
/// stable_revision_id = config.require("stableRevisionId")
/// app = awsx.lambda_.WebFunction("app",
///     runtime=awsx.lambda_.WebFunctionRuntime.NODE_JS24_X,
///     code={
///         "archive": pulumi.FileArchive("./app"),
///     })
/// test = awsx.lambda_.WebFunctionEndpoint("test",
///     function_name=app.function_name,
///     auth_type=awsx.lambda_.WebFunctionAuthType.APPLICATIO_N_MANAGED,
///     revisions=[{
///         "revision_id": app.revision_id,
///     }])
/// production = awsx.lambda_.WebFunctionEndpoint("production",
///     function_name=app.function_name,
///     auth_type=awsx.lambda_.WebFunctionAuthType.APPLICATIO_N_MANAGED,
///     revisions=[
///         {
///             "revision_id": stable_revision_id,
///             "weight": float(90),
///         },
///         {
///             "revision_id": app.revision_id,
///             "weight": float(10),
///         },
///     ])
/// pulumi.export("testDomainName", test.domain_name)
/// pulumi.export("productionDomainName", production.domain_name)
/// ```
///
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-awsx/sdk/v3/go/awsx/lambda"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi/config"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		cfg := config.New(ctx, "")
/// 		stableRevisionId := cfg.Require("stableRevisionId")
/// 		app, err := lambda.NewWebFunction(ctx, "app", &lambda.WebFunctionArgs{
/// 			Runtime: lambda.WebFunctionRuntimeNodeJS24X,
/// 			Code: &lambda.WebFunctionCodeArgs{
/// 				Archive: pulumi.NewFileArchive("./app"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		test, err := lambda.NewWebFunctionEndpoint(ctx, "test", &lambda.WebFunctionEndpointArgs{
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
/// 		production, err := lambda.NewWebFunctionEndpoint(ctx, "production", &lambda.WebFunctionEndpointArgs{
/// 			FunctionName: app.FunctionName,
/// 			AuthType:     lambda.WebFunctionAuthType_APPLICATION_MANAGED,
/// 			Revisions: lambda.WebFunctionRevisionWeightArray{
/// 				&lambda.WebFunctionRevisionWeightArgs{
/// 					RevisionId: pulumi.String(stableRevisionId),
/// 					Weight:     pulumi.Float64(90),
/// 				},
/// 				&lambda.WebFunctionRevisionWeightArgs{
/// 					RevisionId: app.RevisionId,
/// 					Weight:     pulumi.Float64(10),
/// 				},
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		ctx.Export("testDomainName", test.DomainName)
/// 		ctx.Export("productionDomainName", production.DomainName)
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
///     var config = new Config();
///     var stableRevisionId = config.Require("stableRevisionId");
///     var app = new Awsx.Lambda.WebFunction("app", new()
///     {
///         Runtime = Awsx.Lambda.WebFunctionRuntime.NodeJS24X,
///         Code = new Awsx.Lambda.Inputs.WebFunctionCodeArgs
///         {
///             Archive = new FileArchive("./app"),
///         },
///     });
///
///     var test = new Awsx.Lambda.WebFunctionEndpoint("test", new()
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
///     var production = new Awsx.Lambda.WebFunctionEndpoint("production", new()
///     {
///         FunctionName = app.FunctionName,
///         AuthType = Awsx.Lambda.WebFunctionAuthType.APPLICATION_MANAGED,
///         Revisions = new[]
///         {
///             new Awsx.Lambda.Inputs.WebFunctionRevisionWeightArgs
///             {
///                 RevisionId = stableRevisionId,
///                 Weight = 90.0,
///             },
///             new Awsx.Lambda.Inputs.WebFunctionRevisionWeightArgs
///             {
///                 RevisionId = app.RevisionId,
///                 Weight = 10.0,
///             },
///         },
///     });
///
///     return new Dictionary<string, object?>
///     {
///         ["testDomainName"] = test.DomainName,
///         ["productionDomainName"] = production.DomainName,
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
///         final var config = ctx.config();
///         final var stableRevisionId = config.require("stableRevisionId");
///         var app = new WebFunction("app", WebFunctionArgs.builder()
///             .runtime(com.pulumi.awsx.lambda.enums.WebFunctionRuntime.NodeJS24X)
///             .code(WebFunctionCodeArgs.builder()
///                 .archive(new FileArchive("./app"))
///                 .build())
///             .build());
///
///         var test = new WebFunctionEndpoint("test", WebFunctionEndpointArgs.builder()
///             .functionName(app.functionName())
///             .authType(com.pulumi.awsx.lambda.enums.WebFunctionAuthType.APPLICATION_MANAGED)
///             .revisions(WebFunctionRevisionWeightArgs.builder()
///                 .revisionId(app.revisionId())
///                 .build())
///             .build());
///
///         var production = new WebFunctionEndpoint("production", WebFunctionEndpointArgs.builder()
///             .functionName(app.functionName())
///             .authType(com.pulumi.awsx.lambda.enums.WebFunctionAuthType.APPLICATION_MANAGED)
///             .revisions(
///                 WebFunctionRevisionWeightArgs.builder()
///                     .revisionId(stableRevisionId)
///                     .weight(90.0)
///                     .build(),
///                 WebFunctionRevisionWeightArgs.builder()
///                     .revisionId(app.revisionId())
///                     .weight(10.0)
///                     .build())
///             .build());
///
///         ctx.export("testDomainName", test.domainName());
///         ctx.export("productionDomainName", production.domainName());
///     }
/// }
/// ```
///
/// ```yaml
/// name: lambda-web-canary
/// runtime: yaml
/// configuration:
///   stableRevisionId:
///     type: string
/// resources:
///   app:
///     type: awsx:lambda:WebFunction
///     properties:
///       runtime: nodejs24.x
///       code:
///         archive:
///           fn::fileArchive: ./app
///   test:
///     type: awsx:lambda:WebFunctionEndpoint
///     properties:
///       functionName: ${app.functionName}
///       authType: ApplicationManaged
///       revisions:
///         - revisionId: ${app.revisionId}
///   production:
///     type: awsx:lambda:WebFunctionEndpoint
///     properties:
///       functionName: ${app.functionName}
///       authType: ApplicationManaged
///       revisions:
///         - revisionId: ${stableRevisionId}
///           weight: 90
///         - revisionId: ${app.revisionId}
///           weight: 10
/// outputs:
///   testDomainName: ${test.domainName}
///   productionDomainName: ${production.domainName}
/// ```
///
///
///
/// The test endpoint sends all requests to the current revision. To promote the current revision, update `production.revisions` to contain only `app.revisionId`. To roll back, use only the stable revision ID. The endpoint does not advance or roll back the weights automatically.
///
/// When you split traffic, provide a positive whole-number weight for each revision. The weights must total 100. A single revision receives 100% by default.
///
/// ### Serve multiple Regions
///
/// Set `endpointType` to `MultiRegion` to serve one global URL. Lambda routes requests by latency, without health-based failover. List at least one additional Region in `regions`. Lambda includes the home Region automatically.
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
///     endpointType: awsx.lambda.WebFunctionEndpointType.MULTI_REGION,
///     regions: ["us-west-2"],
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
///     endpoint_type=awsx.lambda_.WebFunctionEndpointType.MULT_I_REGION,
///     regions=["us-west-2"],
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
/// 			EndpointType: lambda.WebFunctionEndpointType_MULTI_REGION,
/// 			Regions: pulumi.StringArray{
/// 				pulumi.String("us-west-2"),
/// 			},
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
///         EndpointType = Awsx.Lambda.WebFunctionEndpointType.MULTI_REGION,
///         Regions = new[]
///         {
///             "us-west-2",
///         },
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
///             .endpointType(com.pulumi.awsx.lambda.enums.WebFunctionEndpointType.MULTI_REGION)
///             .regions("us-west-2")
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
/// name: lambda-web-multi-region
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
///       endpointType: MultiRegion
///       regions:
///         - us-west-2
///       revisions:
///         - revisionId: ${app.revisionId}
/// outputs:
///   domainName: ${endpoint.domainName}
/// ```
///
///
///
/// Configure the AWS Cloud Control provider with a home Region other than `us-west-2` for this example. Use `PerRegion` and the `regionalDomainNames` output to route clients to individual Regions yourself. The `domainName` and `regionalDomainNames` outputs contain hostnames without the `https://` scheme. Revisions that use an egress network connector support only `HomeRegion` endpoints.
///
/// Changing the endpoint type or serving Regions replaces the endpoint and can change its URLs. To avoid interrupting clients, create a second endpoint and switch clients to its URLs before removing the first endpoint.
class WebFunctionEndpoint extends pulumi.ComponentResource {
  /// Hostname for a HomeRegion or MultiRegion endpoint, without `https://`. For PerRegion use
  /// regionalDomainNames.
  late final pulumi.Output<String?> domainName;

  /// ARN of the endpoint. Use it to scope IAM invocation permissions.
  late final pulumi.Output<String?> endpointArn;

  /// Hostnames without `https://` for individual serving Regions, keyed by Region code.
  late final pulumi.Output<Map<String, String>?> regionalDomainNames;

  /// Creates a new [WebFunctionEndpoint].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [WebFunctionEndpoint]. {@macro pulumi_lambda_web_function_endpoint_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  WebFunctionEndpoint(
    String name, {
    WebFunctionEndpointArgs? args,
    pulumi.ComponentResourceOptions? options,
  }) : super(
         'awsx:lambda:WebFunctionEndpoint',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.ComponentResourceOptions(version: '3.16.0').merge(options),
         remote: true,
       ) {
    domainName = registerOutput<String?>('domainName');
    endpointArn = registerOutput<String?>('endpointArn');
    regionalDomainNames = registerOutput<Map<String, String>?>(
      'regionalDomainNames',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

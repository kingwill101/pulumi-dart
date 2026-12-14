import 'package:pulumi/pulumi.dart' as pulumi;
import 'domain_name_args.dart';
import 'domain_name_domain_name_configuration.dart';
import 'domain_name_mutual_tls_authentication.dart';
import 'domain_name_state.dart';

/// Manages an Amazon API Gateway Version 2 domain name.
/// More information can be found in the [Amazon API Gateway Developer Guide](https://docs.aws.amazon.com/apigateway/latest/developerguide/how-to-custom-domains.html).
///
/// &gt; **Note:** This resource establishes ownership of and the TLS settings for
/// a particular domain name. An API stage can be associated with the domain name using the `aws.apigatewayv2.ApiMapping` resource.
///
/// ## Example Usage
///
/// ### Basic
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.apigatewayv2.DomainName("example", {
///     domainNameConfiguration: {
///         certificateArn: exampleAwsAcmCertificate.arn,
///         endpointType: "REGIONAL",
///         securityPolicy: "TLS_1_2",
///     },
///     domainName: "ws-api.example.com",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.apigatewayv2.DomainName("example",
///     domain_name_configuration={
///         "certificate_arn": example_aws_acm_certificate["arn"],
///         "endpoint_type": "REGIONAL",
///         "security_policy": "TLS_1_2",
///     },
///     domain_name="ws-api.example.com")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.ApiGatewayV2.DomainName("example", new()
///     {
///         DomainNameConfiguration = new Aws.ApiGatewayV2.Inputs.DomainNameDomainNameConfigurationArgs
///         {
///             CertificateArn = exampleAwsAcmCertificate.Arn,
///             EndpointType = "REGIONAL",
///             SecurityPolicy = "TLS_1_2",
///         },
///         Domain = "ws-api.example.com",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/apigatewayv2"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := apigatewayv2.NewDomainName(ctx, "example", &apigatewayv2.DomainNameArgs{
/// 			DomainNameConfiguration: &apigatewayv2.DomainNameDomainNameConfigurationArgs{
/// 				CertificateArn: pulumi.Any(exampleAwsAcmCertificate.Arn),
/// 				EndpointType:   pulumi.String("REGIONAL"),
/// 				SecurityPolicy: pulumi.String("TLS_1_2"),
/// 			},
/// 			DomainName: pulumi.String("ws-api.example.com"),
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
/// resource "aws_apigatewayv2_domain_name" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   domain_name_configuration {
///     certificate_arn = exampleAwsAcmCertificate.arn
///     endpoint_type   = "REGIONAL"
///     security_policy = "TLS_1_2"
///   }
///   domain_name = "ws-api.example.com"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.apigatewayv2.DomainName;
/// import com.pulumi.aws.apigatewayv2.DomainNameArgs;
/// import com.pulumi.aws.apigatewayv2.inputs.DomainNameDomainNameConfigurationArgs;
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
///         var example = new DomainName("example", DomainNameArgs.builder()
///             .domainNameConfiguration(DomainNameDomainNameConfigurationArgs.builder()
///                 .certificateArn(exampleAwsAcmCertificate.get("arn"))
///                 .endpointType("REGIONAL")
///                 .securityPolicy("TLS_1_2")
///                 .build())
///             .domainName("ws-api.example.com")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:apigatewayv2:DomainName
///     properties:
///       domainNameConfiguration:
///         certificateArn: ${exampleAwsAcmCertificate.arn}
///         endpointType: REGIONAL
///         securityPolicy: TLS_1_2
///       domainName: ws-api.example.com
/// ```
///
///
/// ### Associated Route 53 Resource Record
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.apigatewayv2.DomainName("example", {
///     domainNameConfiguration: {
///         certificateArn: exampleAwsAcmCertificate.arn,
///         endpointType: "REGIONAL",
///         securityPolicy: "TLS_1_2",
///     },
///     domainName: "http-api.example.com",
/// });
/// const exampleRecord = new aws.route53.Record("example", {
///     aliases: [{
///         name: example.domainNameConfiguration.targetDomainName,
///         zoneId: example.domainNameConfiguration.hostedZoneId,
///         evaluateTargetHealth: false,
///     }],
///     name: example.domainName,
///     type: aws.route53.RecordType.A,
///     zoneId: exampleAwsRoute53Zone.zoneId,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.apigatewayv2.DomainName("example",
///     domain_name_configuration={
///         "certificate_arn": example_aws_acm_certificate["arn"],
///         "endpoint_type": "REGIONAL",
///         "security_policy": "TLS_1_2",
///     },
///     domain_name="http-api.example.com")
/// example_record = aws.route53.Record("example",
///     aliases=[{
///         "name": example.domain_name_configuration.target_domain_name,
///         "zone_id": example.domain_name_configuration.hosted_zone_id,
///         "evaluate_target_health": False,
///     }],
///     name=example.domain_name,
///     type=aws.route53.RecordType.A,
///     zone_id=example_aws_route53_zone["zoneId"])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.ApiGatewayV2.DomainName("example", new()
///     {
///         DomainNameConfiguration = new Aws.ApiGatewayV2.Inputs.DomainNameDomainNameConfigurationArgs
///         {
///             CertificateArn = exampleAwsAcmCertificate.Arn,
///             EndpointType = "REGIONAL",
///             SecurityPolicy = "TLS_1_2",
///         },
///         Domain = "http-api.example.com",
///     });
///
///     var exampleRecord = new Aws.Route53.Record("example", new()
///     {
///         Aliases = new[]
///         {
///             new Aws.Route53.Inputs.RecordAliasArgs
///             {
///                 Name = example.DomainNameConfiguration.Apply(domainNameConfiguration => domainNameConfiguration.TargetDomainName),
///                 ZoneId = example.DomainNameConfiguration.Apply(domainNameConfiguration => domainNameConfiguration.HostedZoneId),
///                 EvaluateTargetHealth = false,
///             },
///         },
///         Name = example.Domain,
///         Type = Aws.Route53.RecordType.A,
///         ZoneId = exampleAwsRoute53Zone.ZoneId,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/apigatewayv2"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/route53"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := apigatewayv2.NewDomainName(ctx, "example", &apigatewayv2.DomainNameArgs{
/// 			DomainNameConfiguration: &apigatewayv2.DomainNameDomainNameConfigurationArgs{
/// 				CertificateArn: pulumi.Any(exampleAwsAcmCertificate.Arn),
/// 				EndpointType:   pulumi.String("REGIONAL"),
/// 				SecurityPolicy: pulumi.String("TLS_1_2"),
/// 			},
/// 			DomainName: pulumi.String("http-api.example.com"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = route53.NewRecord(ctx, "example", &route53.RecordArgs{
/// 			Aliases: route53.RecordAliasArray{
/// 				&route53.RecordAliasArgs{
/// 					Name:                 example.DomainNameConfiguration.TargetDomainName(),
/// 					ZoneId:               example.DomainNameConfiguration.HostedZoneId(),
/// 					EvaluateTargetHealth: pulumi.Bool(false),
/// 				},
/// 			},
/// 			Name:   example.DomainName,
/// 			Type:   pulumi.String(route53.RecordTypeA),
/// 			ZoneId: pulumi.Any(exampleAwsRoute53Zone.ZoneId),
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
/// resource "aws_apigatewayv2_domain_name" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   domain_name_configuration {
///     certificate_arn = exampleAwsAcmCertificate.arn
///     endpoint_type   = "REGIONAL"
///     security_policy = "TLS_1_2"
///   }
///   domain_name = "http-api.example.com"
/// }
/// resource "aws_route53_record" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   alias {
///     name                   = aws_apigatewayv2_domain_name.example.domain_name_configuration[0].target_domain_name
///     zone_id                = aws_apigatewayv2_domain_name.example.domain_name_configuration[0].hosted_zone_id
///     evaluate_target_health = false
///   }
///   name    = aws_apigatewayv2_domain_name.example.domain_name
///   type    = "A"
///   zone_id = exampleAwsRoute53Zone.zoneId
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.apigatewayv2.DomainName;
/// import com.pulumi.aws.apigatewayv2.DomainNameArgs;
/// import com.pulumi.aws.apigatewayv2.inputs.DomainNameDomainNameConfigurationArgs;
/// import com.pulumi.aws.route53.Record;
/// import com.pulumi.aws.route53.RecordArgs;
/// import com.pulumi.aws.route53.inputs.RecordAliasArgs;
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
///         var example = new DomainName("example", DomainNameArgs.builder()
///             .domainNameConfiguration(DomainNameDomainNameConfigurationArgs.builder()
///                 .certificateArn(exampleAwsAcmCertificate.get("arn"))
///                 .endpointType("REGIONAL")
///                 .securityPolicy("TLS_1_2")
///                 .build())
///             .domainName("http-api.example.com")
///             .build());
///
///         var exampleRecord = new Record("exampleRecord", RecordArgs.builder()
///             .aliases(RecordAliasArgs.builder()
///                 .name(example.domainNameConfiguration().applyValue(_domainNameConfiguration -> _domainNameConfiguration.targetDomainName()))
///                 .zoneId(example.domainNameConfiguration().applyValue(_domainNameConfiguration -> _domainNameConfiguration.hostedZoneId()))
///                 .evaluateTargetHealth(false)
///                 .build())
///             .name(example.domainName())
///             .type(com.pulumi.aws.route53_RecordType.enums.RecordType.A)
///             .zoneId(exampleAwsRoute53Zone.get("zoneId"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:apigatewayv2:DomainName
///     properties:
///       domainNameConfiguration:
///         certificateArn: ${exampleAwsAcmCertificate.arn}
///         endpointType: REGIONAL
///         securityPolicy: TLS_1_2
///       domainName: http-api.example.com
///   exampleRecord:
///     type: aws:route53:Record
///     name: example
///     properties:
///       aliases:
///         - name: ${example.domainNameConfiguration.targetDomainName}
///           zoneId: ${example.domainNameConfiguration.hostedZoneId}
///           evaluateTargetHealth: false
///       name: ${example.domainName}
///       type: A
///       zoneId: ${exampleAwsRoute53Zone.zoneId}
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import `aws.apigatewayv2.DomainName` using the domain name. For example:
///
/// ```sh
/// $ pulumi import aws:apigatewayv2/domainName:DomainName example ws-api.example.com
/// ```
class DomainName extends pulumi.CustomResource {
  /// [API mapping selection expression](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-mapping-selection-expressions) for the domain name.
  late final pulumi.Output<String> apiMappingSelectionExpression;
  /// ARN of the domain name.
  late final pulumi.Output<String> arn;
  /// Domain name. Must be between 1 and 512 characters in length.
  late final pulumi.Output<String> domainName;
  /// Domain name configuration. See below.
  late final pulumi.Output<DomainNameDomainNameConfiguration> domainNameConfiguration;
  /// Mutual TLS authentication configuration for the domain name.
  late final pulumi.Output<DomainNameMutualTlsAuthentication?> mutualTlsAuthentication;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;
  /// Mode to route traffic for the domain name. Valid values: `API_MAPPING_ONLY`, `ROUTING_RULE_ONLY`, `ROUTING_RULE_THEN_API_MAPPING`.
  late final pulumi.Output<String> routingMode;
  /// Map of tags to assign to the domain name. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;
  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Creates a new [DomainName].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [DomainName]. {@macro pulumi_apigatewayv2_domain_name_domain_name_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  DomainName(
    String name, {
    DomainNameArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:apigatewayv2/domainName:DomainName',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.56.0').merge(options),
        ) {
    apiMappingSelectionExpression = registerOutput<String>('apiMappingSelectionExpression');
    arn = registerOutput<String>('arn');
    domainName = registerOutput<String>('domainName');
    domainNameConfiguration = registerOutput<DomainNameDomainNameConfiguration>('domainNameConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return DomainNameDomainNameConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    mutualTlsAuthentication = registerOutput<DomainNameMutualTlsAuthentication?>('mutualTlsAuthentication', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return DomainNameMutualTlsAuthentication.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    routingMode = registerOutput<String>('routingMode');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
  }

  /// Gets an existing [DomainName] resource's state with the given [name] and [id].
  static DomainName get(
    String name,
    pulumi.Input<String> id, {
    DomainNameState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return DomainName._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  DomainName._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:apigatewayv2/domainName:DomainName',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    apiMappingSelectionExpression = registerOutput<String>('apiMappingSelectionExpression');
    arn = registerOutput<String>('arn');
    domainName = registerOutput<String>('domainName');
    domainNameConfiguration = registerOutput<DomainNameDomainNameConfiguration>('domainNameConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return DomainNameDomainNameConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    mutualTlsAuthentication = registerOutput<DomainNameMutualTlsAuthentication?>('mutualTlsAuthentication', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return DomainNameMutualTlsAuthentication.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    routingMode = registerOutput<String>('routingMode');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
  }

  /// Creates a typed reference to an existing [DomainName] resource.
  DomainName.reference(String urn)
    : super(
        'aws:apigatewayv2/domainName:DomainName',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    apiMappingSelectionExpression = registerOutput<String>('apiMappingSelectionExpression');
    arn = registerOutput<String>('arn');
    domainName = registerOutput<String>('domainName');
    domainNameConfiguration = registerOutput<DomainNameDomainNameConfiguration>('domainNameConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return DomainNameDomainNameConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    mutualTlsAuthentication = registerOutput<DomainNameMutualTlsAuthentication?>('mutualTlsAuthentication', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return DomainNameMutualTlsAuthentication.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    routingMode = registerOutput<String>('routingMode');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
  }
}

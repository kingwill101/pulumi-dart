import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_domain_args.dart';
import 'get_domain_result.dart';

/// Use this data source to get information about an Elasticsearch Domain
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const myDomain = aws.elasticsearch.getDomain({
///     domainName: "my-domain-name",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// my_domain = aws.elasticsearch.get_domain(domain_name="my-domain-name")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var myDomain = Aws.ElasticSearch.GetDomain.Invoke(new()
///     {
///         DomainName = "my-domain-name",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/elasticsearch"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := elasticsearch.LookupDomain(ctx, &elasticsearch.LookupDomainArgs{
/// 			DomainName: "my-domain-name",
/// 		}, nil)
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
/// data "aws_elasticsearch_domain" "myDomain" {
///   domain_name = "my-domain-name"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.elasticsearch.ElasticsearchFunctions;
/// import com.pulumi.aws.elasticsearch.inputs.GetDomainArgs;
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
///         final var myDomain = ElasticsearchFunctions.getDomain(GetDomainArgs.builder()
///             .domainName("my-domain-name")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// variables:
///   myDomain:
///     fn::invoke:
///       function: aws:elasticsearch:getDomain
///       arguments:
///         domainName: my-domain-name
/// ```
/// [args] Arguments passed to this invoke. {@macro pulumi_elasticsearch_get_domain_get_domain_args_doc}
/// [options] Invoke options controlling this call.
Future<GetDomainResult> getDomain(
  GetDomainArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'aws:elasticsearch/getDomain:getDomain',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetDomainResult.fromMap(result);
}

pulumi.Output<GetDomainResult> getDomainOutput(
  GetDomainArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'aws:elasticsearch/getDomain:getDomain',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetDomainResult.fromMap);
}

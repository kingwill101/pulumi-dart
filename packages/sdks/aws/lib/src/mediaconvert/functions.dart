import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_queue_args.dart';
import 'get_queue_result.dart';

/// Retrieve information about a AWS Elemental MediaConvert Queue.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = aws.mediaconvert.getQueue({
///     id: "tf-example-queue",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.mediaconvert.get_queue(id="tf-example-queue")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = Aws.MediaConvert.GetQueue.Invoke(new()
///     {
///         Id = "tf-example-queue",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/mediaconvert"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := mediaconvert.LookupQueue(ctx, &mediaconvert.LookupQueueArgs{
/// 			Id: "tf-example-queue",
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
/// data "aws_mediaconvert_queue" "example" {
///   id = "tf-example-queue"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.mediaconvert.MediaconvertFunctions;
/// import com.pulumi.aws.mediaconvert.inputs.GetQueueArgs;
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
///         final var example = MediaconvertFunctions.getQueue(GetQueueArgs.builder()
///             .id("tf-example-queue")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// variables:
///   example:
///     fn::invoke:
///       function: aws:mediaconvert:getQueue
///       arguments:
///         id: tf-example-queue
/// ```
/// [args] Arguments passed to this invoke. {@macro pulumi_mediaconvert_get_queue_get_queue_args_doc}
/// [options] Invoke options controlling this call.
Future<GetQueueResult> getQueue(
  GetQueueArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'aws:mediaconvert/getQueue:getQueue',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetQueueResult.fromMap(result);
}

pulumi.Output<GetQueueResult> getQueueOutput(
  GetQueueArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'aws:mediaconvert/getQueue:getQueue',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetQueueResult.fromMap);
}

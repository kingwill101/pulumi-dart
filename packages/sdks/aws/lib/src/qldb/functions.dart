import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ledger_args.dart';
import 'get_ledger_result.dart';

/// Use this data source to fetch information about a Quantum Ledger Database.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = aws.qldb.getLedger({
///     name: "an_example_ledger",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.qldb.get_ledger(name="an_example_ledger")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = Aws.Qldb.GetLedger.Invoke(new()
///     {
///         Name = "an_example_ledger",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/qldb"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := qldb.LookupLedger(ctx, &qldb.LookupLedgerArgs{
/// 			Name: "an_example_ledger",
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
/// data "aws_qldb_ledger" "example" {
///   name = "an_example_ledger"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.qldb.QldbFunctions;
/// import com.pulumi.aws.qldb.inputs.GetLedgerArgs;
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
///         final var example = QldbFunctions.getLedger(GetLedgerArgs.builder()
///             .name("an_example_ledger")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// variables:
///   example:
///     fn::invoke:
///       function: aws:qldb:getLedger
///       arguments:
///         name: an_example_ledger
/// ```
/// [args] Arguments passed to this invoke. {@macro pulumi_qldb_get_ledger_get_ledger_args_doc}
/// [options] Invoke options controlling this call.
Future<GetLedgerResult> getLedger(
  GetLedgerArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'aws:qldb/getLedger:getLedger',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetLedgerResult.fromMap(result);
}

pulumi.Output<GetLedgerResult> getLedgerOutput(
  GetLedgerArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'aws:qldb/getLedger:getLedger',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetLedgerResult.fromMap);
}

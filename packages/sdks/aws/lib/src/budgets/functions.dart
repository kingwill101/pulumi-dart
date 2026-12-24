import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_budget_args.dart';
import 'get_budget_result.dart';

/// Data source for managing an AWS Web Services Budgets Budget.
///
/// ## Example Usage
///
/// ### Basic Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const test = aws.budgets.getBudget({
///     name: testAwsBudgetsBudget.name,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// test = aws.budgets.get_budget(name=test_aws_budgets_budget["name"])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var test = Aws.Budgets.GetBudget.Invoke(new()
///     {
///         Name = testAwsBudgetsBudget.Name,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/budgets"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := budgets.LookupBudget(ctx, &budgets.LookupBudgetArgs{
/// 			Name: testAwsBudgetsBudget.Name,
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
/// data "aws_budgets_budget" "test" {
///   name = testAwsBudgetsBudget.name
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.budgets.BudgetsFunctions;
/// import com.pulumi.aws.budgets.inputs.GetBudgetArgs;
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
///         final var test = BudgetsFunctions.getBudget(GetBudgetArgs.builder()
///             .name(testAwsBudgetsBudget.get("name"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// variables:
///   test:
///     fn::invoke:
///       function: aws:budgets:getBudget
///       arguments:
///         name: ${testAwsBudgetsBudget.name}
/// ```
/// [args] Arguments passed to this invoke. {@macro pulumi_budgets_get_budget_get_budget_args_doc}
/// [options] Invoke options controlling this call.
Future<GetBudgetResult> getBudget(
  GetBudgetArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'aws:budgets/getBudget:getBudget',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetBudgetResult.fromMap(result);
}

pulumi.Output<GetBudgetResult> getBudgetOutput(
  GetBudgetArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'aws:budgets/getBudget:getBudget',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetBudgetResult.fromMap);
}

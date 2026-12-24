import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_db_backups_args.dart';
import 'get_db_backups_result.dart';

/// Data source for listing Amazon Timestream for InfluxDB backups.
///
/// ## Example Usage
///
/// ### List All Backups
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = aws.timestreaminfluxdb.getDbBackups({});
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.timestreaminfluxdb.get_db_backups()
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = Aws.TimestreamInfluxDB.GetDbBackups.Invoke();
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/timestreaminfluxdb"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := timestreaminfluxdb.GetDbBackups(ctx, &timestreaminfluxdb.GetDbBackupsArgs{}, nil)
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
/// data "aws_timestreaminfluxdb_db_backups" "example" {
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.timestreaminfluxdb.TimestreaminfluxdbFunctions;
/// import com.pulumi.aws.timestreaminfluxdb.inputs.GetDbBackupsArgs;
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
///         final var example = TimestreaminfluxdbFunctions.getDbBackups(GetDbBackupsArgs.builder()
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// variables:
///   example:
///     fn::invoke:
///       function: aws:timestreaminfluxdb:getDbBackups
///       arguments: {}
/// ```
///
///
/// ### List Backups for a Specific Resource
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = aws.timestreaminfluxdb.getDbBackups({
///     dbResourceId: exampleAwsTimestreaminfluxdbDbInstance.id,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.timestreaminfluxdb.get_db_backups(db_resource_id=example_aws_timestreaminfluxdb_db_instance["id"])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = Aws.TimestreamInfluxDB.GetDbBackups.Invoke(new()
///     {
///         DbResourceId = exampleAwsTimestreaminfluxdbDbInstance.Id,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/timestreaminfluxdb"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := timestreaminfluxdb.GetDbBackups(ctx, &timestreaminfluxdb.GetDbBackupsArgs{
/// 			DbResourceId: pulumi.StringRef(exampleAwsTimestreaminfluxdbDbInstance.Id),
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
/// data "aws_timestreaminfluxdb_db_backups" "example" {
///   db_resource_id = exampleAwsTimestreaminfluxdbDbInstance.id
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.timestreaminfluxdb.TimestreaminfluxdbFunctions;
/// import com.pulumi.aws.timestreaminfluxdb.inputs.GetDbBackupsArgs;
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
///         final var example = TimestreaminfluxdbFunctions.getDbBackups(GetDbBackupsArgs.builder()
///             .dbResourceId(exampleAwsTimestreaminfluxdbDbInstance.get("id"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// variables:
///   example:
///     fn::invoke:
///       function: aws:timestreaminfluxdb:getDbBackups
///       arguments:
///         dbResourceId: ${exampleAwsTimestreaminfluxdbDbInstance.id}
/// ```
/// [args] Arguments passed to this invoke. {@macro pulumi_timestreaminfluxdb_get_db_backups_get_db_backups_args_doc}
/// [options] Invoke options controlling this call.
Future<GetDbBackupsResult> getDbBackups(
  GetDbBackupsArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'aws:timestreaminfluxdb/getDbBackups:getDbBackups',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetDbBackupsResult.fromMap(result);
}

pulumi.Output<GetDbBackupsResult> getDbBackupsOutput(
  GetDbBackupsArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'aws:timestreaminfluxdb/getDbBackups:getDbBackups',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetDbBackupsResult.fromMap);
}

import 'package:pulumi/pulumi.dart' as pulumi;
import 'environment_args.dart';
import 'environment_last_updated.dart';
import 'environment_logging_configuration.dart';
import 'environment_network_configuration.dart';
import 'environment_state.dart';

/// Creates a MWAA Environment resource.
///
/// ## Example Usage
///
/// A MWAA Environment requires an IAM role (`aws.iam.Role`), two subnets in the private zone (`aws.ec2.Subnet`) and a versioned S3 bucket (`aws.s3.Bucket`).
///
/// ### Basic Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.mwaa.Environment("example", {
///     networkConfiguration: {
///         securityGroupIds: [exampleAwsSecurityGroup.id],
///         subnetIds: _private.map(__item => __item.id),
///     },
///     dagS3Path: "dags/",
///     executionRoleArn: exampleAwsIamRole.arn,
///     name: "example",
///     sourceBucketArn: exampleAwsS3Bucket.arn,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.mwaa.Environment("example",
///     network_configuration={
///         "security_group_ids": [example_aws_security_group["id"]],
///         "subnet_ids": [__item["id"] for __item in private],
///     },
///     dag_s3_path="dags/",
///     execution_role_arn=example_aws_iam_role["arn"],
///     name="example",
///     source_bucket_arn=example_aws_s3_bucket["arn"])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Mwaa.Environment("example", new()
///     {
///         NetworkConfiguration = new Aws.Mwaa.Inputs.EnvironmentNetworkConfigurationArgs
///         {
///             SecurityGroupIds = new[]
///             {
///                 exampleAwsSecurityGroup.Id,
///             },
///             SubnetIds = @private.Select(__item => __item.Id).ToList(),
///         },
///         DagS3Path = "dags/",
///         ExecutionRoleArn = exampleAwsIamRole.Arn,
///         Name = "example",
///         SourceBucketArn = exampleAwsS3Bucket.Arn,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/mwaa"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
/// func main() {
/// pulumi.Run(func(ctx *pulumi.Context) error {
/// _, err := mwaa.NewEnvironment(ctx, "example", &mwaa.EnvironmentArgs{
/// NetworkConfiguration: &mwaa.EnvironmentNetworkConfigurationArgs{
/// SecurityGroupIds: pulumi.StringArray{
/// exampleAwsSecurityGroup.Id,
/// },
/// SubnetIds: pulumi.StringArray(%!v(PANIC=Format method: fatal: A failure has occurred: unlowered splat expression @ example.pp:3,24-37)),
/// },
/// DagS3Path: pulumi.String("dags/"),
/// ExecutionRoleArn: pulumi.Any(exampleAwsIamRole.Arn),
/// Name: pulumi.String("example"),
/// SourceBucketArn: pulumi.Any(exampleAwsS3Bucket.Arn),
/// })
/// if err != nil {
/// return err
/// }
/// return nil
/// })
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
/// resource "aws_mwaa_environment" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   network_configuration {
///     security_group_ids = [exampleAwsSecurityGroup.id]
///     subnet_ids         = private[*].id
///   }
///   dag_s3_path        = "dags/"
///   execution_role_arn = exampleAwsIamRole.arn
///   name               = "example"
///   source_bucket_arn  = exampleAwsS3Bucket.arn
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.mwaa.Environment;
/// import com.pulumi.aws.mwaa.EnvironmentArgs;
/// import com.pulumi.aws.mwaa.inputs.EnvironmentNetworkConfigurationArgs;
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
///         var example = new Environment("example", EnvironmentArgs.builder()
///             .networkConfiguration(EnvironmentNetworkConfigurationArgs.builder()
///                 .securityGroupIds(exampleAwsSecurityGroup.get("id"))
///                 .subnetIds(private_.stream().map(element -> element.get("id")).collect(toList()))
///                 .build())
///             .dagS3Path("dags/")
///             .executionRoleArn(exampleAwsIamRole.get("arn"))
///             .name("example")
///             .sourceBucketArn(exampleAwsS3Bucket.get("arn"))
///             .build());
///
///     }
/// }
/// ```
///
///
/// ### Example with Airflow configuration options
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.mwaa.Environment("example", {
///     networkConfiguration: {
///         securityGroupIds: [exampleAwsSecurityGroup.id],
///         subnetIds: _private.map(__item => __item.id),
///     },
///     airflowConfigurationOptions: {
///         "core.default_task_retries": "16",
///         "core.parallelism": "1",
///     },
///     dagS3Path: "dags/",
///     executionRoleArn: exampleAwsIamRole.arn,
///     name: "example",
///     sourceBucketArn: exampleAwsS3Bucket.arn,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.mwaa.Environment("example",
///     network_configuration={
///         "security_group_ids": [example_aws_security_group["id"]],
///         "subnet_ids": [__item["id"] for __item in private],
///     },
///     airflow_configuration_options={
///         "core.default_task_retries": "16",
///         "core.parallelism": "1",
///     },
///     dag_s3_path="dags/",
///     execution_role_arn=example_aws_iam_role["arn"],
///     name="example",
///     source_bucket_arn=example_aws_s3_bucket["arn"])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Mwaa.Environment("example", new()
///     {
///         NetworkConfiguration = new Aws.Mwaa.Inputs.EnvironmentNetworkConfigurationArgs
///         {
///             SecurityGroupIds = new[]
///             {
///                 exampleAwsSecurityGroup.Id,
///             },
///             SubnetIds = @private.Select(__item => __item.Id).ToList(),
///         },
///         AirflowConfigurationOptions =
///         {
///             { "core.default_task_retries", "16" },
///             { "core.parallelism", "1" },
///         },
///         DagS3Path = "dags/",
///         ExecutionRoleArn = exampleAwsIamRole.Arn,
///         Name = "example",
///         SourceBucketArn = exampleAwsS3Bucket.Arn,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/mwaa"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
/// func main() {
/// pulumi.Run(func(ctx *pulumi.Context) error {
/// _, err := mwaa.NewEnvironment(ctx, "example", &mwaa.EnvironmentArgs{
/// NetworkConfiguration: &mwaa.EnvironmentNetworkConfigurationArgs{
/// SecurityGroupIds: pulumi.StringArray{
/// exampleAwsSecurityGroup.Id,
/// },
/// SubnetIds: pulumi.StringArray(%!v(PANIC=Format method: fatal: A failure has occurred: unlowered splat expression @ example.pp:3,24-37)),
/// },
/// AirflowConfigurationOptions: pulumi.StringMap{
/// "core.default_task_retries": pulumi.String("16"),
/// "core.parallelism": pulumi.String("1"),
/// },
/// DagS3Path: pulumi.String("dags/"),
/// ExecutionRoleArn: pulumi.Any(exampleAwsIamRole.Arn),
/// Name: pulumi.String("example"),
/// SourceBucketArn: pulumi.Any(exampleAwsS3Bucket.Arn),
/// })
/// if err != nil {
/// return err
/// }
/// return nil
/// })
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
/// resource "aws_mwaa_environment" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   network_configuration {
///     security_group_ids = [exampleAwsSecurityGroup.id]
///     subnet_ids         = private[*].id
///   }
///   airflow_configuration_options = {
///     "core.default_task_retries" = 16
///     "core.parallelism"          = 1
///   }
///   dag_s3_path        = "dags/"
///   execution_role_arn = exampleAwsIamRole.arn
///   name               = "example"
///   source_bucket_arn  = exampleAwsS3Bucket.arn
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.mwaa.Environment;
/// import com.pulumi.aws.mwaa.EnvironmentArgs;
/// import com.pulumi.aws.mwaa.inputs.EnvironmentNetworkConfigurationArgs;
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
///         var example = new Environment("example", EnvironmentArgs.builder()
///             .networkConfiguration(EnvironmentNetworkConfigurationArgs.builder()
///                 .securityGroupIds(exampleAwsSecurityGroup.get("id"))
///                 .subnetIds(private_.stream().map(element -> element.get("id")).collect(toList()))
///                 .build())
///             .airflowConfigurationOptions(Map.ofEntries(
///                 Map.entry("core.default_task_retries", "16"),
///                 Map.entry("core.parallelism", "1")
///             ))
///             .dagS3Path("dags/")
///             .executionRoleArn(exampleAwsIamRole.get("arn"))
///             .name("example")
///             .sourceBucketArn(exampleAwsS3Bucket.get("arn"))
///             .build());
///
///     }
/// }
/// ```
///
///
/// ### Example with logging configurations
///
/// Note that Airflow task logs are enabled by default with the `INFO` log level.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.mwaa.Environment("example", {
///     loggingConfiguration: {
///         dagProcessingLogs: {
///             enabled: true,
///             logLevel: "DEBUG",
///         },
///         schedulerLogs: {
///             enabled: true,
///             logLevel: "INFO",
///         },
///         taskLogs: {
///             enabled: true,
///             logLevel: "WARNING",
///         },
///         webserverLogs: {
///             enabled: true,
///             logLevel: "ERROR",
///         },
///         workerLogs: {
///             enabled: true,
///             logLevel: "CRITICAL",
///         },
///     },
///     networkConfiguration: {
///         securityGroupIds: [exampleAwsSecurityGroup.id],
///         subnetIds: _private.map(__item => __item.id),
///     },
///     dagS3Path: "dags/",
///     executionRoleArn: exampleAwsIamRole.arn,
///     name: "example",
///     sourceBucketArn: exampleAwsS3Bucket.arn,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.mwaa.Environment("example",
///     logging_configuration={
///         "dag_processing_logs": {
///             "enabled": True,
///             "log_level": "DEBUG",
///         },
///         "scheduler_logs": {
///             "enabled": True,
///             "log_level": "INFO",
///         },
///         "task_logs": {
///             "enabled": True,
///             "log_level": "WARNING",
///         },
///         "webserver_logs": {
///             "enabled": True,
///             "log_level": "ERROR",
///         },
///         "worker_logs": {
///             "enabled": True,
///             "log_level": "CRITICAL",
///         },
///     },
///     network_configuration={
///         "security_group_ids": [example_aws_security_group["id"]],
///         "subnet_ids": [__item["id"] for __item in private],
///     },
///     dag_s3_path="dags/",
///     execution_role_arn=example_aws_iam_role["arn"],
///     name="example",
///     source_bucket_arn=example_aws_s3_bucket["arn"])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Mwaa.Environment("example", new()
///     {
///         LoggingConfiguration = new Aws.Mwaa.Inputs.EnvironmentLoggingConfigurationArgs
///         {
///             DagProcessingLogs = new Aws.Mwaa.Inputs.EnvironmentLoggingConfigurationDagProcessingLogsArgs
///             {
///                 Enabled = true,
///                 LogLevel = "DEBUG",
///             },
///             SchedulerLogs = new Aws.Mwaa.Inputs.EnvironmentLoggingConfigurationSchedulerLogsArgs
///             {
///                 Enabled = true,
///                 LogLevel = "INFO",
///             },
///             TaskLogs = new Aws.Mwaa.Inputs.EnvironmentLoggingConfigurationTaskLogsArgs
///             {
///                 Enabled = true,
///                 LogLevel = "WARNING",
///             },
///             WebserverLogs = new Aws.Mwaa.Inputs.EnvironmentLoggingConfigurationWebserverLogsArgs
///             {
///                 Enabled = true,
///                 LogLevel = "ERROR",
///             },
///             WorkerLogs = new Aws.Mwaa.Inputs.EnvironmentLoggingConfigurationWorkerLogsArgs
///             {
///                 Enabled = true,
///                 LogLevel = "CRITICAL",
///             },
///         },
///         NetworkConfiguration = new Aws.Mwaa.Inputs.EnvironmentNetworkConfigurationArgs
///         {
///             SecurityGroupIds = new[]
///             {
///                 exampleAwsSecurityGroup.Id,
///             },
///             SubnetIds = @private.Select(__item => __item.Id).ToList(),
///         },
///         DagS3Path = "dags/",
///         ExecutionRoleArn = exampleAwsIamRole.Arn,
///         Name = "example",
///         SourceBucketArn = exampleAwsS3Bucket.Arn,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/mwaa"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
/// func main() {
/// pulumi.Run(func(ctx *pulumi.Context) error {
/// _, err := mwaa.NewEnvironment(ctx, "example", &mwaa.EnvironmentArgs{
/// LoggingConfiguration: &mwaa.EnvironmentLoggingConfigurationArgs{
/// DagProcessingLogs: &mwaa.EnvironmentLoggingConfigurationDagProcessingLogsArgs{
/// Enabled: pulumi.Bool(true),
/// LogLevel: pulumi.String("DEBUG"),
/// },
/// SchedulerLogs: &mwaa.EnvironmentLoggingConfigurationSchedulerLogsArgs{
/// Enabled: pulumi.Bool(true),
/// LogLevel: pulumi.String("INFO"),
/// },
/// TaskLogs: &mwaa.EnvironmentLoggingConfigurationTaskLogsArgs{
/// Enabled: pulumi.Bool(true),
/// LogLevel: pulumi.String("WARNING"),
/// },
/// WebserverLogs: &mwaa.EnvironmentLoggingConfigurationWebserverLogsArgs{
/// Enabled: pulumi.Bool(true),
/// LogLevel: pulumi.String("ERROR"),
/// },
/// WorkerLogs: &mwaa.EnvironmentLoggingConfigurationWorkerLogsArgs{
/// Enabled: pulumi.Bool(true),
/// LogLevel: pulumi.String("CRITICAL"),
/// },
/// },
/// NetworkConfiguration: &mwaa.EnvironmentNetworkConfigurationArgs{
/// SecurityGroupIds: pulumi.StringArray{
/// exampleAwsSecurityGroup.Id,
/// },
/// SubnetIds: pulumi.StringArray(%!v(PANIC=Format method: fatal: A failure has occurred: unlowered splat expression @ example.pp:25,24-37)),
/// },
/// DagS3Path: pulumi.String("dags/"),
/// ExecutionRoleArn: pulumi.Any(exampleAwsIamRole.Arn),
/// Name: pulumi.String("example"),
/// SourceBucketArn: pulumi.Any(exampleAwsS3Bucket.Arn),
/// })
/// if err != nil {
/// return err
/// }
/// return nil
/// })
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
/// resource "aws_mwaa_environment" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   logging_configuration {
///     dag_processing_logs {
///       enabled   = true
///       log_level = "DEBUG"
///     }
///     scheduler_logs {
///       enabled   = true
///       log_level = "INFO"
///     }
///     task_logs {
///       enabled   = true
///       log_level = "WARNING"
///     }
///     webserver_logs {
///       enabled   = true
///       log_level = "ERROR"
///     }
///     worker_logs {
///       enabled   = true
///       log_level = "CRITICAL"
///     }
///   }
///   network_configuration {
///     security_group_ids = [exampleAwsSecurityGroup.id]
///     subnet_ids         = private[*].id
///   }
///   dag_s3_path        = "dags/"
///   execution_role_arn = exampleAwsIamRole.arn
///   name               = "example"
///   source_bucket_arn  = exampleAwsS3Bucket.arn
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.mwaa.Environment;
/// import com.pulumi.aws.mwaa.EnvironmentArgs;
/// import com.pulumi.aws.mwaa.inputs.EnvironmentLoggingConfigurationArgs;
/// import com.pulumi.aws.mwaa.inputs.EnvironmentLoggingConfigurationDagProcessingLogsArgs;
/// import com.pulumi.aws.mwaa.inputs.EnvironmentLoggingConfigurationSchedulerLogsArgs;
/// import com.pulumi.aws.mwaa.inputs.EnvironmentLoggingConfigurationTaskLogsArgs;
/// import com.pulumi.aws.mwaa.inputs.EnvironmentLoggingConfigurationWebserverLogsArgs;
/// import com.pulumi.aws.mwaa.inputs.EnvironmentLoggingConfigurationWorkerLogsArgs;
/// import com.pulumi.aws.mwaa.inputs.EnvironmentNetworkConfigurationArgs;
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
///         var example = new Environment("example", EnvironmentArgs.builder()
///             .loggingConfiguration(EnvironmentLoggingConfigurationArgs.builder()
///                 .dagProcessingLogs(EnvironmentLoggingConfigurationDagProcessingLogsArgs.builder()
///                     .enabled(true)
///                     .logLevel("DEBUG")
///                     .build())
///                 .schedulerLogs(EnvironmentLoggingConfigurationSchedulerLogsArgs.builder()
///                     .enabled(true)
///                     .logLevel("INFO")
///                     .build())
///                 .taskLogs(EnvironmentLoggingConfigurationTaskLogsArgs.builder()
///                     .enabled(true)
///                     .logLevel("WARNING")
///                     .build())
///                 .webserverLogs(EnvironmentLoggingConfigurationWebserverLogsArgs.builder()
///                     .enabled(true)
///                     .logLevel("ERROR")
///                     .build())
///                 .workerLogs(EnvironmentLoggingConfigurationWorkerLogsArgs.builder()
///                     .enabled(true)
///                     .logLevel("CRITICAL")
///                     .build())
///                 .build())
///             .networkConfiguration(EnvironmentNetworkConfigurationArgs.builder()
///                 .securityGroupIds(exampleAwsSecurityGroup.get("id"))
///                 .subnetIds(private_.stream().map(element -> element.get("id")).collect(toList()))
///                 .build())
///             .dagS3Path("dags/")
///             .executionRoleArn(exampleAwsIamRole.get("arn"))
///             .name("example")
///             .sourceBucketArn(exampleAwsS3Bucket.get("arn"))
///             .build());
///
///     }
/// }
/// ```
///
///
/// ### Example with tags
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.mwaa.Environment("example", {
///     networkConfiguration: {
///         securityGroupIds: [exampleAwsSecurityGroup.id],
///         subnetIds: _private.map(__item => __item.id),
///     },
///     dagS3Path: "dags/",
///     executionRoleArn: exampleAwsIamRole.arn,
///     name: "example",
///     sourceBucketArn: exampleAwsS3Bucket.arn,
///     tags: {
///         Name: "example",
///         Environment: "production",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.mwaa.Environment("example",
///     network_configuration={
///         "security_group_ids": [example_aws_security_group["id"]],
///         "subnet_ids": [__item["id"] for __item in private],
///     },
///     dag_s3_path="dags/",
///     execution_role_arn=example_aws_iam_role["arn"],
///     name="example",
///     source_bucket_arn=example_aws_s3_bucket["arn"],
///     tags={
///         "Name": "example",
///         "Environment": "production",
///     })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Mwaa.Environment("example", new()
///     {
///         NetworkConfiguration = new Aws.Mwaa.Inputs.EnvironmentNetworkConfigurationArgs
///         {
///             SecurityGroupIds = new[]
///             {
///                 exampleAwsSecurityGroup.Id,
///             },
///             SubnetIds = @private.Select(__item => __item.Id).ToList(),
///         },
///         DagS3Path = "dags/",
///         ExecutionRoleArn = exampleAwsIamRole.Arn,
///         Name = "example",
///         SourceBucketArn = exampleAwsS3Bucket.Arn,
///         Tags =
///         {
///             { "Name", "example" },
///             { "Environment", "production" },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/mwaa"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
/// func main() {
/// pulumi.Run(func(ctx *pulumi.Context) error {
/// _, err := mwaa.NewEnvironment(ctx, "example", &mwaa.EnvironmentArgs{
/// NetworkConfiguration: &mwaa.EnvironmentNetworkConfigurationArgs{
/// SecurityGroupIds: pulumi.StringArray{
/// exampleAwsSecurityGroup.Id,
/// },
/// SubnetIds: pulumi.StringArray(%!v(PANIC=Format method: fatal: A failure has occurred: unlowered splat expression @ example.pp:3,24-37)),
/// },
/// DagS3Path: pulumi.String("dags/"),
/// ExecutionRoleArn: pulumi.Any(exampleAwsIamRole.Arn),
/// Name: pulumi.String("example"),
/// SourceBucketArn: pulumi.Any(exampleAwsS3Bucket.Arn),
/// Tags: pulumi.StringMap{
/// "Name": pulumi.String("example"),
/// "Environment": pulumi.String("production"),
/// },
/// })
/// if err != nil {
/// return err
/// }
/// return nil
/// })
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
/// resource "aws_mwaa_environment" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   network_configuration {
///     security_group_ids = [exampleAwsSecurityGroup.id]
///     subnet_ids         = private[*].id
///   }
///   dag_s3_path        = "dags/"
///   execution_role_arn = exampleAwsIamRole.arn
///   name               = "example"
///   source_bucket_arn  = exampleAwsS3Bucket.arn
///   tags = {
///     "Name"        = "example"
///     "Environment" = "production"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.mwaa.Environment;
/// import com.pulumi.aws.mwaa.EnvironmentArgs;
/// import com.pulumi.aws.mwaa.inputs.EnvironmentNetworkConfigurationArgs;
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
///         var example = new Environment("example", EnvironmentArgs.builder()
///             .networkConfiguration(EnvironmentNetworkConfigurationArgs.builder()
///                 .securityGroupIds(exampleAwsSecurityGroup.get("id"))
///                 .subnetIds(private_.stream().map(element -> element.get("id")).collect(toList()))
///                 .build())
///             .dagS3Path("dags/")
///             .executionRoleArn(exampleAwsIamRole.get("arn"))
///             .name("example")
///             .sourceBucketArn(exampleAwsS3Bucket.get("arn"))
///             .tags(Map.ofEntries(
///                 Map.entry("Name", "example"),
///                 Map.entry("Environment", "production")
///             ))
///             .build());
///
///     }
/// }
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import MWAA Environment using `Name`. For example:
///
/// ```sh
/// $ pulumi import aws:mwaa/environment:Environment example MyAirflowEnvironment
/// ```
class Environment extends pulumi.CustomResource {
  /// Airflow override options. Check the [Official documentation](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-env-variables.html#configuring-env-variables-reference) for all possible configuration options.
  late final pulumi.Output<Map<String, String>?> airflowConfigurationOptions;
  /// Airflow version of your environment, will be set by default to the latest version that MWAA supports. Changing to a new major version forces a new resource unless the current version is `2.11.0` or later, in which case the environment is upgraded in place. See [Changing the Apache Airflow version](https://docs.aws.amazon.com/mwaa/latest/userguide/upgrading-environment.html).
  late final pulumi.Output<String> airflowVersion;
  /// ARN of the MWAA Environment.
  late final pulumi.Output<String> arn;
  /// Date and time the environment was last updated.
  late final pulumi.Output<String> createdAt;
  /// Relative path to the DAG folder on your Amazon S3 storage bucket. For example, dags. For more information, see [Importing DAGs on Amazon MWAA](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-dag-import.html).
  late final pulumi.Output<String> dagS3Path;
  /// VPC endpoint for the environment's Amazon RDS database.
  late final pulumi.Output<String> databaseVpcEndpointService;
  /// Whether the VPC endpoints configured for the environment are created and managed by the customer or by AWS. If set to `SERVICE`, Amazon MWAA will create and manage the required VPC endpoints in your VPC. If set to `CUSTOMER`, you must create, and manage, the VPC endpoints for your VPC. Defaults to `SERVICE` if not set.
  late final pulumi.Output<String> endpointManagement;
  /// Environment class for the cluster. Possible options are `mw1.micro`, `mw1.small`, `mw1.medium`, `mw1.large`. Will be set by default to `mw1.small`. Please check the [AWS Pricing](https://aws.amazon.com/de/managed-workflows-for-apache-airflow/pricing/) for more information about the environment classes.
  late final pulumi.Output<String> environmentClass;
  /// ARN of the task execution role that the Amazon MWAA and its environment can assume. Check the [official AWS documentation](https://docs.aws.amazon.com/mwaa/latest/userguide/mwaa-create-role.html) for the detailed role specification.
  late final pulumi.Output<String> executionRoleArn;
  /// ARN of your KMS key that you want to use for encryption. Will be set to the ARN of the managed KMS key `aws/airflow` by default. Please check the [Official Documentation](https://docs.aws.amazon.com/mwaa/latest/userguide/custom-keys-certs.html) for more information.
  late final pulumi.Output<String?> kmsKey;
  /// Information about the last update of the environment. See `lastUpdated` Block for details.
  late final pulumi.Output<List<EnvironmentLastUpdated>> lastUpdateds;
  /// Apache Airflow logs you want to send to Amazon CloudWatch Logs. See `loggingConfiguration` Block for details.
  late final pulumi.Output<EnvironmentLoggingConfiguration> loggingConfiguration;
  /// Maximum number of web servers that you want to run in your environment. Value need to be between `2` and `5` if `environmentClass` is not `mw1.micro`, `1` otherwise.
  late final pulumi.Output<int> maxWebservers;
  /// Maximum number of workers that can be automatically scaled up. Value need to be between `1` and `25`. Will be `10` by default.
  late final pulumi.Output<int> maxWorkers;
  /// Minimum number of web servers that you want to run in your environment. Value need to be between `2` and `5` if `environmentClass` is not `mw1.micro`, `1` otherwise.
  late final pulumi.Output<int> minWebservers;
  /// Minimum number of workers that you want to run in your environment. Will be `1` by default.
  late final pulumi.Output<int> minWorkers;
  /// Name of the Apache Airflow Environment.
  late final pulumi.Output<String> name;
  /// Network configuration for your Apache Airflow Environment. This includes two private subnets as well as security groups for the Airflow environment. Each subnet requires internet connection, otherwise the deployment will fail. See `networkConfiguration` Block for details.
  late final pulumi.Output<EnvironmentNetworkConfiguration> networkConfiguration;
  /// Version of the plugins.zip file you want to use.
  late final pulumi.Output<String> pluginsS3ObjectVersion;
  /// Relative path to the plugins.zip file on your Amazon S3 storage bucket. For example, plugins.zip. If a relative path is provided in the request, then pluginsS3ObjectVersion is required. For more information, see [Importing DAGs on Amazon MWAA](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-dag-import.html).
  late final pulumi.Output<String?> pluginsS3Path;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;
  /// Version of the requirements.txt file you want to use.
  late final pulumi.Output<String> requirementsS3ObjectVersion;
  /// Relative path to the requirements.txt file on your Amazon S3 storage bucket. For example, requirements.txt. If a relative path is provided in the request, then requirementsS3ObjectVersion is required. For more information, see [Importing DAGs on Amazon MWAA](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-dag-import.html).
  late final pulumi.Output<String?> requirementsS3Path;
  /// Number of schedulers that you want to run in your environment. v2.0.2 and above accepts `2` - `5`, default `2`. v1.10.12 accepts `1`.
  late final pulumi.Output<int> schedulers;
  /// Service Role ARN of the Amazon MWAA Environment.
  late final pulumi.Output<String> serviceRoleArn;
  /// ARN of your Amazon S3 storage bucket. For example, arn:aws:s3:::airflow-mybucketname.
  late final pulumi.Output<String> sourceBucketArn;
  /// Version of the startup shell script you want to use. You must specify the version ID that Amazon S3 assigns to the file every time you update the script.
  late final pulumi.Output<String> startupScriptS3ObjectVersion;
  /// Relative path to the script hosted in your bucket. The script runs as your environment starts before starting the Apache Airflow process. Use this script to install dependencies, modify configuration options, and set environment variables. See [Using a startup script](https://docs.aws.amazon.com/mwaa/latest/userguide/using-startup-script.html). Supported for environment versions 2.x and later.
  late final pulumi.Output<String?> startupScriptS3Path;
  /// Status of the last update.
  late final pulumi.Output<String> status;
  /// Map of resource tags to associate with the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;
  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;
  /// Whether the webserver should be accessible over the internet or via your specified VPC. Possible options: `PRIVATE_ONLY` (default), `PUBLIC_ONLY` and `PUBLIC_AND_PRIVATE`.
  late final pulumi.Output<String> webserverAccessMode;
  /// Webserver URL of the MWAA Environment.
  late final pulumi.Output<String> webserverUrl;
  /// VPC endpoint for the environment's web server.
  late final pulumi.Output<String> webserverVpcEndpointService;
  /// Start date for the weekly maintenance window.
  late final pulumi.Output<String> weeklyMaintenanceWindowStart;
  /// Worker replacement strategy. Valid values: `FORCED`, `GRACEFUL`.
  late final pulumi.Output<String> workerReplacementStrategy;

  /// Creates a new [Environment].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Environment]. {@macro pulumi_mwaa_environment_environment_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Environment(
    String name, {
    EnvironmentArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:mwaa/environment:Environment',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
          additionalSecretOutputs: const ['airflowConfigurationOptions'],
        ) {
    airflowConfigurationOptions = registerOutput<Map<String, String>?>('airflowConfigurationOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); }, isSecret: true);
    airflowVersion = registerOutput<String>('airflowVersion');
    arn = registerOutput<String>('arn');
    createdAt = registerOutput<String>('createdAt');
    dagS3Path = registerOutput<String>('dagS3Path');
    databaseVpcEndpointService = registerOutput<String>('databaseVpcEndpointService');
    endpointManagement = registerOutput<String>('endpointManagement');
    environmentClass = registerOutput<String>('environmentClass');
    executionRoleArn = registerOutput<String>('executionRoleArn');
    kmsKey = registerOutput<String?>('kmsKey');
    lastUpdateds = registerOutput<List<EnvironmentLastUpdated>>('lastUpdateds', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<EnvironmentLastUpdated>(guardedValue, (value) => EnvironmentLastUpdated.fromMap((value as Map).cast<String, dynamic>())); });
    loggingConfiguration = registerOutput<EnvironmentLoggingConfiguration>('loggingConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return EnvironmentLoggingConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    maxWebservers = registerOutput<int>('maxWebservers');
    maxWorkers = registerOutput<int>('maxWorkers');
    minWebservers = registerOutput<int>('minWebservers');
    minWorkers = registerOutput<int>('minWorkers');
    this.name = registerOutput<String>('name');
    networkConfiguration = registerOutput<EnvironmentNetworkConfiguration>('networkConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return EnvironmentNetworkConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    pluginsS3ObjectVersion = registerOutput<String>('pluginsS3ObjectVersion');
    pluginsS3Path = registerOutput<String?>('pluginsS3Path');
    region = registerOutput<String>('region');
    requirementsS3ObjectVersion = registerOutput<String>('requirementsS3ObjectVersion');
    requirementsS3Path = registerOutput<String?>('requirementsS3Path');
    schedulers = registerOutput<int>('schedulers');
    serviceRoleArn = registerOutput<String>('serviceRoleArn');
    sourceBucketArn = registerOutput<String>('sourceBucketArn');
    startupScriptS3ObjectVersion = registerOutput<String>('startupScriptS3ObjectVersion');
    startupScriptS3Path = registerOutput<String?>('startupScriptS3Path');
    status = registerOutput<String>('status');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    webserverAccessMode = registerOutput<String>('webserverAccessMode');
    webserverUrl = registerOutput<String>('webserverUrl');
    webserverVpcEndpointService = registerOutput<String>('webserverVpcEndpointService');
    weeklyMaintenanceWindowStart = registerOutput<String>('weeklyMaintenanceWindowStart');
    workerReplacementStrategy = registerOutput<String>('workerReplacementStrategy');
  }

  /// Gets an existing [Environment] resource's state with the given [name] and [id].
  static Environment get(
    String name,
    pulumi.Input<String> id, {
    EnvironmentState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Environment._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Environment._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:mwaa/environment:Environment',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    airflowConfigurationOptions = registerOutput<Map<String, String>?>('airflowConfigurationOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); }, isSecret: true);
    airflowVersion = registerOutput<String>('airflowVersion');
    arn = registerOutput<String>('arn');
    createdAt = registerOutput<String>('createdAt');
    dagS3Path = registerOutput<String>('dagS3Path');
    databaseVpcEndpointService = registerOutput<String>('databaseVpcEndpointService');
    endpointManagement = registerOutput<String>('endpointManagement');
    environmentClass = registerOutput<String>('environmentClass');
    executionRoleArn = registerOutput<String>('executionRoleArn');
    kmsKey = registerOutput<String?>('kmsKey');
    lastUpdateds = registerOutput<List<EnvironmentLastUpdated>>('lastUpdateds', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<EnvironmentLastUpdated>(guardedValue, (value) => EnvironmentLastUpdated.fromMap((value as Map).cast<String, dynamic>())); });
    loggingConfiguration = registerOutput<EnvironmentLoggingConfiguration>('loggingConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return EnvironmentLoggingConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    maxWebservers = registerOutput<int>('maxWebservers');
    maxWorkers = registerOutput<int>('maxWorkers');
    minWebservers = registerOutput<int>('minWebservers');
    minWorkers = registerOutput<int>('minWorkers');
    this.name = registerOutput<String>('name');
    networkConfiguration = registerOutput<EnvironmentNetworkConfiguration>('networkConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return EnvironmentNetworkConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    pluginsS3ObjectVersion = registerOutput<String>('pluginsS3ObjectVersion');
    pluginsS3Path = registerOutput<String?>('pluginsS3Path');
    region = registerOutput<String>('region');
    requirementsS3ObjectVersion = registerOutput<String>('requirementsS3ObjectVersion');
    requirementsS3Path = registerOutput<String?>('requirementsS3Path');
    schedulers = registerOutput<int>('schedulers');
    serviceRoleArn = registerOutput<String>('serviceRoleArn');
    sourceBucketArn = registerOutput<String>('sourceBucketArn');
    startupScriptS3ObjectVersion = registerOutput<String>('startupScriptS3ObjectVersion');
    startupScriptS3Path = registerOutput<String?>('startupScriptS3Path');
    status = registerOutput<String>('status');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    webserverAccessMode = registerOutput<String>('webserverAccessMode');
    webserverUrl = registerOutput<String>('webserverUrl');
    webserverVpcEndpointService = registerOutput<String>('webserverVpcEndpointService');
    weeklyMaintenanceWindowStart = registerOutput<String>('weeklyMaintenanceWindowStart');
    workerReplacementStrategy = registerOutput<String>('workerReplacementStrategy');
  }

  /// Creates a typed reference to an existing [Environment] resource.
  Environment.reference(String urn)
    : super(
        'aws:mwaa/environment:Environment',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
          additionalSecretOutputs: const ['airflowConfigurationOptions'],
        isResourceReference: true,
      ) {
    airflowConfigurationOptions = registerOutput<Map<String, String>?>('airflowConfigurationOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); }, isSecret: true);
    airflowVersion = registerOutput<String>('airflowVersion');
    arn = registerOutput<String>('arn');
    createdAt = registerOutput<String>('createdAt');
    dagS3Path = registerOutput<String>('dagS3Path');
    databaseVpcEndpointService = registerOutput<String>('databaseVpcEndpointService');
    endpointManagement = registerOutput<String>('endpointManagement');
    environmentClass = registerOutput<String>('environmentClass');
    executionRoleArn = registerOutput<String>('executionRoleArn');
    kmsKey = registerOutput<String?>('kmsKey');
    lastUpdateds = registerOutput<List<EnvironmentLastUpdated>>('lastUpdateds', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<EnvironmentLastUpdated>(guardedValue, (value) => EnvironmentLastUpdated.fromMap((value as Map).cast<String, dynamic>())); });
    loggingConfiguration = registerOutput<EnvironmentLoggingConfiguration>('loggingConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return EnvironmentLoggingConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    maxWebservers = registerOutput<int>('maxWebservers');
    maxWorkers = registerOutput<int>('maxWorkers');
    minWebservers = registerOutput<int>('minWebservers');
    minWorkers = registerOutput<int>('minWorkers');
    this.name = registerOutput<String>('name');
    networkConfiguration = registerOutput<EnvironmentNetworkConfiguration>('networkConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return EnvironmentNetworkConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    pluginsS3ObjectVersion = registerOutput<String>('pluginsS3ObjectVersion');
    pluginsS3Path = registerOutput<String?>('pluginsS3Path');
    region = registerOutput<String>('region');
    requirementsS3ObjectVersion = registerOutput<String>('requirementsS3ObjectVersion');
    requirementsS3Path = registerOutput<String?>('requirementsS3Path');
    schedulers = registerOutput<int>('schedulers');
    serviceRoleArn = registerOutput<String>('serviceRoleArn');
    sourceBucketArn = registerOutput<String>('sourceBucketArn');
    startupScriptS3ObjectVersion = registerOutput<String>('startupScriptS3ObjectVersion');
    startupScriptS3Path = registerOutput<String?>('startupScriptS3Path');
    status = registerOutput<String>('status');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    webserverAccessMode = registerOutput<String>('webserverAccessMode');
    webserverUrl = registerOutput<String>('webserverUrl');
    webserverVpcEndpointService = registerOutput<String>('webserverVpcEndpointService');
    weeklyMaintenanceWindowStart = registerOutput<String>('weeklyMaintenanceWindowStart');
    workerReplacementStrategy = registerOutput<String>('workerReplacementStrategy');
  }
}

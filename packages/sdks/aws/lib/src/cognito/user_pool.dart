import 'package:pulumi/pulumi.dart' as pulumi;
import 'user_pool_account_recovery_setting.dart';
import 'user_pool_admin_create_user_config.dart';
import 'user_pool_args.dart';
import 'user_pool_device_configuration.dart';
import 'user_pool_email_configuration.dart';
import 'user_pool_email_mfa_configuration.dart';
import 'user_pool_lambda_config.dart';
import 'user_pool_password_policy.dart';
import 'user_pool_schema.dart';
import 'user_pool_sign_in_policy.dart';
import 'user_pool_sms_configuration.dart';
import 'user_pool_software_token_mfa_configuration.dart';
import 'user_pool_state.dart';
import 'user_pool_user_attribute_update_settings.dart';
import 'user_pool_user_pool_add_ons.dart';
import 'user_pool_username_configuration.dart';
import 'user_pool_verification_message_template.dart';
import 'user_pool_web_authn_configuration.dart';

/// Provides a Cognito User Pool resource.
///
/// ## Example Usage
///
/// ### Basic configuration
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const pool = new aws.cognito.UserPool("pool", {name: "mypool"});
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// pool = aws.cognito.UserPool("pool", name="mypool")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var pool = new Aws.Cognito.UserPool("pool", new()
///     {
///         Name = "mypool",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/cognito"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := cognito.NewUserPool(ctx, "pool", &cognito.UserPoolArgs{
/// 			Name: pulumi.String("mypool"),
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
/// resource "aws_cognito_user_pool" "pool" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name = "mypool"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.cognito.UserPool;
/// import com.pulumi.aws.cognito.UserPoolArgs;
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
///         var pool = new UserPool("pool", UserPoolArgs.builder()
///             .name("mypool")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   pool:
///     type: aws:cognito:UserPool
///     properties:
///       name: mypool
/// ```
///
///
/// ### Enabling SMS and Software Token Multi-Factor Authentication
///
/// The IAM role in `snsCallerArn` must trust Amazon Cognito, with an `sts:ExternalId` condition matching `externalId`, and allow `sns:Publish`.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const assumeRole = aws.iam.getPolicyDocument({
///     statements: [{
///         conditions: [{
///             test: "StringEquals",
///             variable: "sts:ExternalId",
///             values: ["example"],
///         }],
///         principals: [{
///             type: "Service",
///             identifiers: ["cognito-idp.amazonaws.com"],
///         }],
///         effect: "Allow",
///         actions: ["sts:AssumeRole"],
///     }],
/// });
/// const exampleRole = new aws.iam.Role("example", {
///     name: "example-cognito-sms",
///     assumeRolePolicy: assumeRole.then(assumeRole => assumeRole.json),
/// });
/// const example = new aws.cognito.UserPool("example", {
///     smsConfiguration: {
///         externalId: "example",
///         snsCallerArn: exampleRole.arn,
///         snsRegion: "us-east-1",
///     },
///     softwareTokenMfaConfiguration: {
///         enabled: true,
///     },
///     mfaConfiguration: "ON",
///     smsAuthenticationMessage: "Your code is {####}",
/// });
/// const snsPublish = aws.iam.getPolicyDocument({
///     statements: [{
///         effect: "Allow",
///         actions: ["sns:Publish"],
///         resources: ["*"],
///     }],
/// });
/// const exampleRolePolicy = new aws.iam.RolePolicy("example", {
///     name: "sns-publish",
///     role: exampleRole.id,
///     policy: snsPublish.then(snsPublish => snsPublish.json),
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// assume_role = aws.iam.get_policy_document(statements=[{
///     "conditions": [{
///         "test": "StringEquals",
///         "variable": "sts:ExternalId",
///         "values": ["example"],
///     }],
///     "principals": [{
///         "type": "Service",
///         "identifiers": ["cognito-idp.amazonaws.com"],
///     }],
///     "effect": "Allow",
///     "actions": ["sts:AssumeRole"],
/// }])
/// example_role = aws.iam.Role("example",
///     name="example-cognito-sms",
///     assume_role_policy=assume_role.json)
/// example = aws.cognito.UserPool("example",
///     sms_configuration={
///         "external_id": "example",
///         "sns_caller_arn": example_role.arn,
///         "sns_region": "us-east-1",
///     },
///     software_token_mfa_configuration={
///         "enabled": True,
///     },
///     mfa_configuration="ON",
///     sms_authentication_message="Your code is {####}")
/// sns_publish = aws.iam.get_policy_document(statements=[{
///     "effect": "Allow",
///     "actions": ["sns:Publish"],
///     "resources": ["*"],
/// }])
/// example_role_policy = aws.iam.RolePolicy("example",
///     name="sns-publish",
///     role=example_role.id,
///     policy=sns_publish.json)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var assumeRole = Aws.Iam.GetPolicyDocument.Invoke(new()
///     {
///         Statements = new[]
///         {
///             new Aws.Iam.Inputs.GetPolicyDocumentStatementInputArgs
///             {
///                 Conditions = new[]
///                 {
///                     new Aws.Iam.Inputs.GetPolicyDocumentStatementConditionInputArgs
///                     {
///                         Test = "StringEquals",
///                         Variable = "sts:ExternalId",
///                         Values = new[]
///                         {
///                             "example",
///                         },
///                     },
///                 },
///                 Principals = new[]
///                 {
///                     new Aws.Iam.Inputs.GetPolicyDocumentStatementPrincipalInputArgs
///                     {
///                         Type = "Service",
///                         Identifiers = new[]
///                         {
///                             "cognito-idp.amazonaws.com",
///                         },
///                     },
///                 },
///                 Effect = "Allow",
///                 Actions = new[]
///                 {
///                     "sts:AssumeRole",
///                 },
///             },
///         },
///     });
///
///     var exampleRole = new Aws.Iam.Role("example", new()
///     {
///         Name = "example-cognito-sms",
///         AssumeRolePolicy = assumeRole.Apply(getPolicyDocumentResult => getPolicyDocumentResult.Json),
///     });
///
///     var example = new Aws.Cognito.UserPool("example", new()
///     {
///         SmsConfiguration = new Aws.Cognito.Inputs.UserPoolSmsConfigurationArgs
///         {
///             ExternalId = "example",
///             SnsCallerArn = exampleRole.Arn,
///             SnsRegion = "us-east-1",
///         },
///         SoftwareTokenMfaConfiguration = new Aws.Cognito.Inputs.UserPoolSoftwareTokenMfaConfigurationArgs
///         {
///             Enabled = true,
///         },
///         MfaConfiguration = "ON",
///         SmsAuthenticationMessage = "Your code is {####}",
///     });
///
///     var snsPublish = Aws.Iam.GetPolicyDocument.Invoke(new()
///     {
///         Statements = new[]
///         {
///             new Aws.Iam.Inputs.GetPolicyDocumentStatementInputArgs
///             {
///                 Effect = "Allow",
///                 Actions = new[]
///                 {
///                     "sns:Publish",
///                 },
///                 Resources = new[]
///                 {
///                     "*",
///                 },
///             },
///         },
///     });
///
///     var exampleRolePolicy = new Aws.Iam.RolePolicy("example", new()
///     {
///         Name = "sns-publish",
///         Role = exampleRole.Id,
///         Policy = snsPublish.Apply(getPolicyDocumentResult => getPolicyDocumentResult.Json),
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/cognito"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/iam"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		assumeRole, err := iam.GetPolicyDocument(ctx, &iam.GetPolicyDocumentArgs{
/// 			Statements: []iam.GetPolicyDocumentStatement{
/// 				{
/// 					Conditions: []iam.GetPolicyDocumentStatementCondition{
/// 						{
/// 							Test:     "StringEquals",
/// 							Variable: "sts:ExternalId",
/// 							Values: []string{
/// 								"example",
/// 							},
/// 						},
/// 					},
/// 					Principals: []iam.GetPolicyDocumentStatementPrincipal{
/// 						{
/// 							Type: "Service",
/// 							Identifiers: []string{
/// 								"cognito-idp.amazonaws.com",
/// 							},
/// 						},
/// 					},
/// 					Effect: pulumi.StringRef("Allow"),
/// 					Actions: []string{
/// 						"sts:AssumeRole",
/// 					},
/// 				},
/// 			},
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleRole, err := iam.NewRole(ctx, "example", &iam.RoleArgs{
/// 			Name:             pulumi.String("example-cognito-sms"),
/// 			AssumeRolePolicy: pulumi.String(assumeRole.Json),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = cognito.NewUserPool(ctx, "example", &cognito.UserPoolArgs{
/// 			SmsConfiguration: &cognito.UserPoolSmsConfigurationArgs{
/// 				ExternalId:   pulumi.String("example"),
/// 				SnsCallerArn: exampleRole.Arn,
/// 				SnsRegion:    pulumi.String("us-east-1"),
/// 			},
/// 			SoftwareTokenMfaConfiguration: &cognito.UserPoolSoftwareTokenMfaConfigurationArgs{
/// 				Enabled: pulumi.Bool(true),
/// 			},
/// 			MfaConfiguration:         pulumi.String("ON"),
/// 			SmsAuthenticationMessage: pulumi.String("Your code is {####}"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		snsPublish, err := iam.GetPolicyDocument(ctx, &iam.GetPolicyDocumentArgs{
/// 			Statements: []iam.GetPolicyDocumentStatement{
/// 				{
/// 					Effect: pulumi.StringRef("Allow"),
/// 					Actions: []string{
/// 						"sns:Publish",
/// 					},
/// 					Resources: []string{
/// 						"*",
/// 					},
/// 				},
/// 			},
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = iam.NewRolePolicy(ctx, "example", &iam.RolePolicyArgs{
/// 			Name:   pulumi.String("sns-publish"),
/// 			Role:   exampleRole.ID(),
/// 			Policy: pulumi.String(snsPublish.Json),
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
/// data "aws_iam_policy_document" "assumeRole" {
///   statement {
///     condition {
///       test     = "StringEquals"
///       variable = "sts:ExternalId"
///       values   = ["example"]
///     }
///     principals {
///       type        = "Service"
///       identifiers = ["cognito-idp.amazonaws.com"]
///     }
///     effect  = "Allow"
///     actions = ["sts:AssumeRole"]
///   }
/// }
/// data "aws_iam_policy_document" "snsPublish" {
///   statement {
///     effect    = "Allow"
///     actions   = ["sns:Publish"]
///     resources = ["*"]
///   }
/// }
///
/// resource "aws_cognito_user_pool" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   sms_configuration {
///     external_id    = "example"
///     sns_caller_arn = aws_iam_role.example.arn
///     sns_region     = "us-east-1"
///   }
///   software_token_mfa_configuration {
///     enabled = true
///   }
///   mfa_configuration          = "ON"
///   sms_authentication_message = "Your code is {####}"
/// }
/// resource "aws_iam_role" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name               = "example-cognito-sms"
///   assume_role_policy = data.aws_iam_policy_document.assumeRole.json
/// }
/// resource "aws_iam_role_policy" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name   = "sns-publish"
///   role   = aws_iam_role.example.id
///   policy = data.aws_iam_policy_document.snsPublish.json
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.iam.IamFunctions;
/// import com.pulumi.aws.iam.inputs.GetPolicyDocumentArgs;
/// import com.pulumi.aws.iam.inputs.GetPolicyDocumentStatementArgs;
/// import com.pulumi.aws.iam.inputs.GetPolicyDocumentStatementConditionArgs;
/// import com.pulumi.aws.iam.inputs.GetPolicyDocumentStatementPrincipalArgs;
/// import com.pulumi.aws.iam.Role;
/// import com.pulumi.aws.iam.RoleArgs;
/// import com.pulumi.aws.cognito.UserPool;
/// import com.pulumi.aws.cognito.UserPoolArgs;
/// import com.pulumi.aws.cognito.inputs.UserPoolSmsConfigurationArgs;
/// import com.pulumi.aws.cognito.inputs.UserPoolSoftwareTokenMfaConfigurationArgs;
/// import com.pulumi.aws.iam.RolePolicy;
/// import com.pulumi.aws.iam.RolePolicyArgs;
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
///         final var assumeRole = IamFunctions.getPolicyDocument(GetPolicyDocumentArgs.builder()
///             .statements(GetPolicyDocumentStatementArgs.builder()
///                 .conditions(GetPolicyDocumentStatementConditionArgs.builder()
///                     .test("StringEquals")
///                     .variable("sts:ExternalId")
///                     .values("example")
///                     .build())
///                 .principals(GetPolicyDocumentStatementPrincipalArgs.builder()
///                     .type("Service")
///                     .identifiers("cognito-idp.amazonaws.com")
///                     .build())
///                 .effect("Allow")
///                 .actions("sts:AssumeRole")
///                 .build())
///             .build());
///
///         var exampleRole = new Role("exampleRole", RoleArgs.builder()
///             .name("example-cognito-sms")
///             .assumeRolePolicy(assumeRole.json())
///             .build());
///
///         var example = new UserPool("example", UserPoolArgs.builder()
///             .smsConfiguration(UserPoolSmsConfigurationArgs.builder()
///                 .externalId("example")
///                 .snsCallerArn(exampleRole.arn())
///                 .snsRegion("us-east-1")
///                 .build())
///             .softwareTokenMfaConfiguration(UserPoolSoftwareTokenMfaConfigurationArgs.builder()
///                 .enabled(true)
///                 .build())
///             .mfaConfiguration("ON")
///             .smsAuthenticationMessage("Your code is {####}")
///             .build());
///
///         final var snsPublish = IamFunctions.getPolicyDocument(GetPolicyDocumentArgs.builder()
///             .statements(GetPolicyDocumentStatementArgs.builder()
///                 .effect("Allow")
///                 .actions("sns:Publish")
///                 .resources("*")
///                 .build())
///             .build());
///
///         var exampleRolePolicy = new RolePolicy("exampleRolePolicy", RolePolicyArgs.builder()
///             .name("sns-publish")
///             .role(exampleRole.id())
///             .policy(snsPublish.json())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:cognito:UserPool
///     properties:
///       smsConfiguration:
///         externalId: example
///         snsCallerArn: ${exampleRole.arn}
///         snsRegion: us-east-1
///       softwareTokenMfaConfiguration:
///         enabled: true
///       mfaConfiguration: ON
///       smsAuthenticationMessage: Your code is {####}
///   exampleRole:
///     type: aws:iam:Role
///     name: example
///     properties:
///       name: example-cognito-sms
///       assumeRolePolicy: ${assumeRole.json}
///   exampleRolePolicy:
///     type: aws:iam:RolePolicy
///     name: example
///     properties:
///       name: sns-publish
///       role: ${exampleRole.id}
///       policy: ${snsPublish.json}
/// variables:
///   assumeRole:
///     fn::invoke:
///       function: aws:iam:getPolicyDocument
///       arguments:
///         statements:
///           - conditions:
///               - test: StringEquals
///                 variable: sts:ExternalId
///                 values:
///                   - example
///             principals:
///               - type: Service
///                 identifiers:
///                   - cognito-idp.amazonaws.com
///             effect: Allow
///             actions:
///               - sts:AssumeRole
///   snsPublish:
///     fn::invoke:
///       function: aws:iam:getPolicyDocument
///       arguments:
///         statements:
///           - effect: Allow
///             actions:
///               - sns:Publish
///             resources:
///               - '*'
/// ```
///
///
/// ### Using Account Recovery Setting
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const test = new aws.cognito.UserPool("test", {
///     accountRecoverySetting: {
///         recoveryMechanisms: [
///             {
///                 name: "verified_email",
///                 priority: 1,
///             },
///             {
///                 name: "verified_phone_number",
///                 priority: 2,
///             },
///         ],
///     },
///     name: "mypool",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// test = aws.cognito.UserPool("test",
///     account_recovery_setting={
///         "recovery_mechanisms": [
///             {
///                 "name": "verified_email",
///                 "priority": 1,
///             },
///             {
///                 "name": "verified_phone_number",
///                 "priority": 2,
///             },
///         ],
///     },
///     name="mypool")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var test = new Aws.Cognito.UserPool("test", new()
///     {
///         AccountRecoverySetting = new Aws.Cognito.Inputs.UserPoolAccountRecoverySettingArgs
///         {
///             RecoveryMechanisms = new[]
///             {
///                 new Aws.Cognito.Inputs.UserPoolAccountRecoverySettingRecoveryMechanismArgs
///                 {
///                     Name = "verified_email",
///                     Priority = 1,
///                 },
///                 new Aws.Cognito.Inputs.UserPoolAccountRecoverySettingRecoveryMechanismArgs
///                 {
///                     Name = "verified_phone_number",
///                     Priority = 2,
///                 },
///             },
///         },
///         Name = "mypool",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/cognito"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := cognito.NewUserPool(ctx, "test", &cognito.UserPoolArgs{
/// 			AccountRecoverySetting: &cognito.UserPoolAccountRecoverySettingArgs{
/// 				RecoveryMechanisms: cognito.UserPoolAccountRecoverySettingRecoveryMechanismArray{
/// 					&cognito.UserPoolAccountRecoverySettingRecoveryMechanismArgs{
/// 						Name:     pulumi.String("verified_email"),
/// 						Priority: pulumi.Int(1),
/// 					},
/// 					&cognito.UserPoolAccountRecoverySettingRecoveryMechanismArgs{
/// 						Name:     pulumi.String("verified_phone_number"),
/// 						Priority: pulumi.Int(2),
/// 					},
/// 				},
/// 			},
/// 			Name: pulumi.String("mypool"),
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
/// resource "aws_cognito_user_pool" "test" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   account_recovery_setting {
///     recovery_mechanism {
///       name     = "verified_email"
///       priority = 1
///     }
///     recovery_mechanism {
///       name     = "verified_phone_number"
///       priority = 2
///     }
///   }
///   name = "mypool"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.cognito.UserPool;
/// import com.pulumi.aws.cognito.UserPoolArgs;
/// import com.pulumi.aws.cognito.inputs.UserPoolAccountRecoverySettingArgs;
/// import com.pulumi.aws.cognito.inputs.UserPoolAccountRecoverySettingRecoveryMechanismArgs;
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
///         var test = new UserPool("test", UserPoolArgs.builder()
///             .accountRecoverySetting(UserPoolAccountRecoverySettingArgs.builder()
///                 .recoveryMechanisms(
///                     UserPoolAccountRecoverySettingRecoveryMechanismArgs.builder()
///                         .name("verified_email")
///                         .priority(1)
///                         .build(),
///                     UserPoolAccountRecoverySettingRecoveryMechanismArgs.builder()
///                         .name("verified_phone_number")
///                         .priority(2)
///                         .build())
///                 .build())
///             .name("mypool")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   test:
///     type: aws:cognito:UserPool
///     properties:
///       accountRecoverySetting:
///         recoveryMechanisms:
///           - name: verified_email
///             priority: 1
///           - name: verified_phone_number
///             priority: 2
///       name: mypool
/// ```
///
///
/// ### Lambda Triggers
///
/// Each Lambda function used as a trigger must grant Amazon Cognito permission to invoke it. Access token customization with `preTokenGenerationConfig` `lambdaVersion` `V2_0` or `V3_0` requires the `ESSENTIALS` or `PLUS` `userPoolTier`.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.cognito.UserPool("example", {
///     lambdaConfig: {
///         preTokenGenerationConfig: {
///             lambdaArn: exampleAwsLambdaFunction.arn,
///             lambdaVersion: "V2_0",
///         },
///         preSignUp: exampleAwsLambdaFunction.arn,
///         postConfirmation: exampleAwsLambdaFunction.arn,
///     },
///     name: "example",
///     userPoolTier: "ESSENTIALS",
/// });
/// const examplePermission = new aws.lambda.Permission("example", {
///     action: "lambda:InvokeFunction",
///     "function": exampleAwsLambdaFunction.functionName,
///     principal: "cognito-idp.amazonaws.com",
///     sourceArn: example.arn,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.cognito.UserPool("example",
///     lambda_config={
///         "pre_token_generation_config": {
///             "lambda_arn": example_aws_lambda_function["arn"],
///             "lambda_version": "V2_0",
///         },
///         "pre_sign_up": example_aws_lambda_function["arn"],
///         "post_confirmation": example_aws_lambda_function["arn"],
///     },
///     name="example",
///     user_pool_tier="ESSENTIALS")
/// example_permission = aws.lambda_.Permission("example",
///     action="lambda:InvokeFunction",
///     function=example_aws_lambda_function["functionName"],
///     principal="cognito-idp.amazonaws.com",
///     source_arn=example.arn)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Cognito.UserPool("example", new()
///     {
///         LambdaConfig = new Aws.Cognito.Inputs.UserPoolLambdaConfigArgs
///         {
///             PreTokenGenerationConfig = new Aws.Cognito.Inputs.UserPoolLambdaConfigPreTokenGenerationConfigArgs
///             {
///                 LambdaArn = exampleAwsLambdaFunction.Arn,
///                 LambdaVersion = "V2_0",
///             },
///             PreSignUp = exampleAwsLambdaFunction.Arn,
///             PostConfirmation = exampleAwsLambdaFunction.Arn,
///         },
///         Name = "example",
///         UserPoolTier = "ESSENTIALS",
///     });
///
///     var examplePermission = new Aws.Lambda.Permission("example", new()
///     {
///         Action = "lambda:InvokeFunction",
///         Function = exampleAwsLambdaFunction.FunctionName,
///         Principal = "cognito-idp.amazonaws.com",
///         SourceArn = example.Arn,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/cognito"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/lambda"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := cognito.NewUserPool(ctx, "example", &cognito.UserPoolArgs{
/// 			LambdaConfig: &cognito.UserPoolLambdaConfigArgs{
/// 				PreTokenGenerationConfig: &cognito.UserPoolLambdaConfigPreTokenGenerationConfigArgs{
/// 					LambdaArn:     pulumi.Any(exampleAwsLambdaFunction.Arn),
/// 					LambdaVersion: pulumi.String("V2_0"),
/// 				},
/// 				PreSignUp:        pulumi.Any(exampleAwsLambdaFunction.Arn),
/// 				PostConfirmation: pulumi.Any(exampleAwsLambdaFunction.Arn),
/// 			},
/// 			Name:         pulumi.String("example"),
/// 			UserPoolTier: pulumi.String("ESSENTIALS"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = lambda.NewPermission(ctx, "example", &lambda.PermissionArgs{
/// 			Action:    pulumi.String("lambda:InvokeFunction"),
/// 			Function:  pulumi.Any(exampleAwsLambdaFunction.FunctionName),
/// 			Principal: pulumi.String("cognito-idp.amazonaws.com"),
/// 			SourceArn: example.Arn,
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
/// resource "aws_cognito_user_pool" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   lambda_config {
///     pre_token_generation_config {
///       lambda_arn     = exampleAwsLambdaFunction.arn
///       lambda_version = "V2_0"
///     }
///     pre_sign_up       = exampleAwsLambdaFunction.arn
///     post_confirmation = exampleAwsLambdaFunction.arn
///   }
///   name           = "example"
///   user_pool_tier = "ESSENTIALS"
/// }
/// resource "aws_lambda_permission" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   action        = "lambda:InvokeFunction"
///   function_name = exampleAwsLambdaFunction.functionName
///   principal     = "cognito-idp.amazonaws.com"
///   source_arn    = aws_cognito_user_pool.example.arn
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.cognito.UserPool;
/// import com.pulumi.aws.cognito.UserPoolArgs;
/// import com.pulumi.aws.cognito.inputs.UserPoolLambdaConfigArgs;
/// import com.pulumi.aws.cognito.inputs.UserPoolLambdaConfigPreTokenGenerationConfigArgs;
/// import com.pulumi.aws.lambda.Permission;
/// import com.pulumi.aws.lambda.PermissionArgs;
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
///         var example = new UserPool("example", UserPoolArgs.builder()
///             .lambdaConfig(UserPoolLambdaConfigArgs.builder()
///                 .preTokenGenerationConfig(UserPoolLambdaConfigPreTokenGenerationConfigArgs.builder()
///                     .lambdaArn(exampleAwsLambdaFunction.get("arn"))
///                     .lambdaVersion("V2_0")
///                     .build())
///                 .preSignUp(exampleAwsLambdaFunction.get("arn"))
///                 .postConfirmation(exampleAwsLambdaFunction.get("arn"))
///                 .build())
///             .name("example")
///             .userPoolTier("ESSENTIALS")
///             .build());
///
///         var examplePermission = new Permission("examplePermission", PermissionArgs.builder()
///             .action("lambda:InvokeFunction")
///             .function(exampleAwsLambdaFunction.get("functionName"))
///             .principal("cognito-idp.amazonaws.com")
///             .sourceArn(example.arn())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:cognito:UserPool
///     properties:
///       lambdaConfig:
///         preTokenGenerationConfig:
///           lambdaArn: ${exampleAwsLambdaFunction.arn}
///           lambdaVersion: V2_0
///         preSignUp: ${exampleAwsLambdaFunction.arn}
///         postConfirmation: ${exampleAwsLambdaFunction.arn}
///       name: example
///       userPoolTier: ESSENTIALS
///   examplePermission:
///     type: aws:lambda:Permission
///     name: example
///     properties:
///       action: lambda:InvokeFunction
///       function: ${exampleAwsLambdaFunction.functionName}
///       principal: cognito-idp.amazonaws.com
///       sourceArn: ${example.arn}
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import Cognito User Pools using the `id`. For example:
///
/// ```sh
/// $ pulumi import aws:cognito/userPool:UserPool pool us-west-2_abc123
/// ```
class UserPool extends pulumi.CustomResource {
  /// Configuration block to define which verified available method a user can use to recover their forgotten password. Detailed below.
  late final pulumi.Output<UserPoolAccountRecoverySetting?> accountRecoverySetting;
  /// Configuration block for creating a new user profile. Detailed below.
  late final pulumi.Output<UserPoolAdminCreateUserConfig> adminCreateUserConfig;
  /// Attributes supported as an alias for this user pool. Valid values: `phoneNumber`, `email`, or `preferredUsername`. Conflicts with `usernameAttributes`.
  late final pulumi.Output<List<String>?> aliasAttributes;
  /// ARN of the user pool.
  late final pulumi.Output<String> arn;
  /// Attributes to be auto-verified. Valid values: `email`, `phoneNumber`.
  late final pulumi.Output<List<String>?> autoVerifiedAttributes;
  /// Date the user pool was created.
  late final pulumi.Output<String> creationDate;
  /// A custom domain name that you provide to Amazon Cognito. This parameter applies only if you use a custom domain to host the sign-up and sign-in pages for your application. For example: `auth.example.com`.
  late final pulumi.Output<String> customDomain;
  /// When active, DeletionProtection prevents accidental deletion of your user pool. Before you can delete a user pool that you have protected against deletion, you must deactivate this feature. Valid values are `ACTIVE` and `INACTIVE`, Default value is `INACTIVE`.
  late final pulumi.Output<String?> deletionProtection;
  /// Configuration block for the user pool's device tracking. Detailed below.
  late final pulumi.Output<UserPoolDeviceConfiguration?> deviceConfiguration;
  /// Holds the domain prefix if the user pool has a domain associated with it.
  late final pulumi.Output<String> domain;
  /// Configuration block for configuring email. Detailed below.
  late final pulumi.Output<UserPoolEmailConfiguration?> emailConfiguration;
  /// Configuration block for configuring email Multi-Factor Authentication (MFA); requires at least 2 `accountRecoverySetting` entries; requires an `emailConfiguration` configuration block. Effective only when `mfaConfiguration` is `ON` or `OPTIONAL`. Detailed below.
  late final pulumi.Output<UserPoolEmailMfaConfiguration?> emailMfaConfiguration;
  /// String representing the email verification message. Conflicts with `verificationMessageTemplate` configuration block `emailMessage` argument.
  late final pulumi.Output<String> emailVerificationMessage;
  /// String representing the email verification subject. Conflicts with `verificationMessageTemplate` configuration block `emailSubject` argument.
  late final pulumi.Output<String> emailVerificationSubject;
  /// Endpoint name of the user pool. Example format: `cognito-idp.REGION.amazonaws.com/xxxx_yyyyy`
  late final pulumi.Output<String> endpoint;
  /// A number estimating the size of the user pool.
  late final pulumi.Output<int> estimatedNumberOfUsers;
  /// Configuration block for the AWS Lambda triggers associated with the user pool. Detailed below.
  late final pulumi.Output<UserPoolLambdaConfig?> lambdaConfig;
  /// Date the user pool was last modified.
  late final pulumi.Output<String> lastModifiedDate;
  /// Multi-Factor Authentication (MFA) configuration for the User Pool. Defaults of `OFF`. Valid values are `OFF` (MFA Tokens are not required), `ON` (MFA is required for all users to sign in; requires at least one of `emailMfaConfiguration`, `smsConfiguration` or `softwareTokenMfaConfiguration` to be configured), or `OPTIONAL` (MFA Will be required only for individual users who have MFA Enabled; requires at least one of `emailMfaConfiguration`, `smsConfiguration` or `softwareTokenMfaConfiguration` to be configured).
  late final pulumi.Output<String?> mfaConfiguration;
  /// Name of the user pool.
  late final pulumi.Output<String> name;
  /// Configuration block for information about the user pool password policy. Detailed below.
  late final pulumi.Output<UserPoolPasswordPolicy> passwordPolicy;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;
  /// Configuration block for the schema attributes of a user pool. Detailed below. Schema attributes from the [standard attribute set](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-attributes.html#cognito-user-pools-standard-attributes) only need to be specified if they are different from the default configuration. Attributes can be added, but not modified or removed. Maximum of 50 attributes.
  late final pulumi.Output<List<UserPoolSchema>?> schemas;
  /// Configuration block for information about the user pool sign in policy. Detailed below.
  late final pulumi.Output<UserPoolSignInPolicy> signInPolicy;
  /// String representing the SMS authentication message. The Message must contain the `{####}` placeholder, which will be replaced with the code.
  late final pulumi.Output<String?> smsAuthenticationMessage;
  /// Configuration block for Short Message Service (SMS) settings. Detailed below. These settings apply to SMS user verification and SMS Multi-Factor Authentication (MFA). SMS MFA is activated only when `mfaConfiguration` is set to `ON` or `OPTIONAL` along with this block. Due to Cognito API restrictions, the SMS configuration cannot be removed without recreating the Cognito User Pool. For user data safety, this resource will ignore the removal of this configuration by disabling drift detection. To force resource recreation after this configuration has been applied, see the `taint` command.
  late final pulumi.Output<UserPoolSmsConfiguration> smsConfiguration;
  /// String representing the SMS verification message. Conflicts with `verificationMessageTemplate` configuration block `smsMessage` argument.
  late final pulumi.Output<String> smsVerificationMessage;
  /// Configuration block for software token Mult-Factor Authentication (MFA) settings. Effective only when `mfaConfiguration` is `ON` or `OPTIONAL`. Detailed below.
  late final pulumi.Output<UserPoolSoftwareTokenMfaConfiguration?> softwareTokenMfaConfiguration;
  /// Map of tags to assign to the User Pool. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;
  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;
  /// Configuration block for user attribute update settings. Detailed below.
  late final pulumi.Output<UserPoolUserAttributeUpdateSettings?> userAttributeUpdateSettings;
  /// Configuration block for user pool add-ons to enable user pool advanced security mode features. Detailed below.
  late final pulumi.Output<UserPoolUserPoolAddOns?> userPoolAddOns;
  /// The user pool [feature plan](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-sign-in-feature-plans.html), or tier. Valid values: `LITE`, `ESSENTIALS`, `PLUS`.
  late final pulumi.Output<String> userPoolTier;
  /// Whether email addresses or phone numbers can be specified as usernames when a user signs up. Conflicts with `aliasAttributes`.
  late final pulumi.Output<List<String>?> usernameAttributes;
  /// Configuration block for username configuration. Detailed below.
  late final pulumi.Output<UserPoolUsernameConfiguration> usernameConfiguration;
  /// Configuration block for verification message templates. Detailed below.
  late final pulumi.Output<UserPoolVerificationMessageTemplate> verificationMessageTemplate;
  /// Configuration block for web authn configuration. Detailed below.
  late final pulumi.Output<UserPoolWebAuthnConfiguration?> webAuthnConfiguration;

  /// Creates a new [UserPool].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [UserPool]. {@macro pulumi_cognito_user_pool_user_pool_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  UserPool(
    String name, {
    UserPoolArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:cognito/userPool:UserPool',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
        ) {
    accountRecoverySetting = registerOutput<UserPoolAccountRecoverySetting?>('accountRecoverySetting', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolAccountRecoverySetting.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    adminCreateUserConfig = registerOutput<UserPoolAdminCreateUserConfig>('adminCreateUserConfig', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolAdminCreateUserConfig.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    aliasAttributes = registerOutput<List<String>?>('aliasAttributes', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    arn = registerOutput<String>('arn');
    autoVerifiedAttributes = registerOutput<List<String>?>('autoVerifiedAttributes', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    creationDate = registerOutput<String>('creationDate');
    customDomain = registerOutput<String>('customDomain');
    deletionProtection = registerOutput<String?>('deletionProtection');
    deviceConfiguration = registerOutput<UserPoolDeviceConfiguration?>('deviceConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolDeviceConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    domain = registerOutput<String>('domain');
    emailConfiguration = registerOutput<UserPoolEmailConfiguration?>('emailConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolEmailConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    emailMfaConfiguration = registerOutput<UserPoolEmailMfaConfiguration?>('emailMfaConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolEmailMfaConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    emailVerificationMessage = registerOutput<String>('emailVerificationMessage');
    emailVerificationSubject = registerOutput<String>('emailVerificationSubject');
    endpoint = registerOutput<String>('endpoint');
    estimatedNumberOfUsers = registerOutput<int>('estimatedNumberOfUsers');
    lambdaConfig = registerOutput<UserPoolLambdaConfig?>('lambdaConfig', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolLambdaConfig.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    lastModifiedDate = registerOutput<String>('lastModifiedDate');
    mfaConfiguration = registerOutput<String?>('mfaConfiguration');
    this.name = registerOutput<String>('name');
    passwordPolicy = registerOutput<UserPoolPasswordPolicy>('passwordPolicy', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolPasswordPolicy.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    schemas = registerOutput<List<UserPoolSchema>?>('schemas', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<UserPoolSchema>(guardedValue, (value) => UserPoolSchema.fromMap((value as Map).cast<String, dynamic>())); });
    signInPolicy = registerOutput<UserPoolSignInPolicy>('signInPolicy', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolSignInPolicy.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    smsAuthenticationMessage = registerOutput<String?>('smsAuthenticationMessage');
    smsConfiguration = registerOutput<UserPoolSmsConfiguration>('smsConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolSmsConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    smsVerificationMessage = registerOutput<String>('smsVerificationMessage');
    softwareTokenMfaConfiguration = registerOutput<UserPoolSoftwareTokenMfaConfiguration?>('softwareTokenMfaConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolSoftwareTokenMfaConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    userAttributeUpdateSettings = registerOutput<UserPoolUserAttributeUpdateSettings?>('userAttributeUpdateSettings', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolUserAttributeUpdateSettings.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    userPoolAddOns = registerOutput<UserPoolUserPoolAddOns?>('userPoolAddOns', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolUserPoolAddOns.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    userPoolTier = registerOutput<String>('userPoolTier');
    usernameAttributes = registerOutput<List<String>?>('usernameAttributes', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    usernameConfiguration = registerOutput<UserPoolUsernameConfiguration>('usernameConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolUsernameConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    verificationMessageTemplate = registerOutput<UserPoolVerificationMessageTemplate>('verificationMessageTemplate', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolVerificationMessageTemplate.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    webAuthnConfiguration = registerOutput<UserPoolWebAuthnConfiguration?>('webAuthnConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolWebAuthnConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
  }

  /// Gets an existing [UserPool] resource's state with the given [name] and [id].
  static UserPool get(
    String name,
    pulumi.Input<String> id, {
    UserPoolState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return UserPool._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  UserPool._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:cognito/userPool:UserPool',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    accountRecoverySetting = registerOutput<UserPoolAccountRecoverySetting?>('accountRecoverySetting', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolAccountRecoverySetting.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    adminCreateUserConfig = registerOutput<UserPoolAdminCreateUserConfig>('adminCreateUserConfig', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolAdminCreateUserConfig.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    aliasAttributes = registerOutput<List<String>?>('aliasAttributes', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    arn = registerOutput<String>('arn');
    autoVerifiedAttributes = registerOutput<List<String>?>('autoVerifiedAttributes', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    creationDate = registerOutput<String>('creationDate');
    customDomain = registerOutput<String>('customDomain');
    deletionProtection = registerOutput<String?>('deletionProtection');
    deviceConfiguration = registerOutput<UserPoolDeviceConfiguration?>('deviceConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolDeviceConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    domain = registerOutput<String>('domain');
    emailConfiguration = registerOutput<UserPoolEmailConfiguration?>('emailConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolEmailConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    emailMfaConfiguration = registerOutput<UserPoolEmailMfaConfiguration?>('emailMfaConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolEmailMfaConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    emailVerificationMessage = registerOutput<String>('emailVerificationMessage');
    emailVerificationSubject = registerOutput<String>('emailVerificationSubject');
    endpoint = registerOutput<String>('endpoint');
    estimatedNumberOfUsers = registerOutput<int>('estimatedNumberOfUsers');
    lambdaConfig = registerOutput<UserPoolLambdaConfig?>('lambdaConfig', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolLambdaConfig.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    lastModifiedDate = registerOutput<String>('lastModifiedDate');
    mfaConfiguration = registerOutput<String?>('mfaConfiguration');
    this.name = registerOutput<String>('name');
    passwordPolicy = registerOutput<UserPoolPasswordPolicy>('passwordPolicy', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolPasswordPolicy.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    schemas = registerOutput<List<UserPoolSchema>?>('schemas', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<UserPoolSchema>(guardedValue, (value) => UserPoolSchema.fromMap((value as Map).cast<String, dynamic>())); });
    signInPolicy = registerOutput<UserPoolSignInPolicy>('signInPolicy', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolSignInPolicy.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    smsAuthenticationMessage = registerOutput<String?>('smsAuthenticationMessage');
    smsConfiguration = registerOutput<UserPoolSmsConfiguration>('smsConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolSmsConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    smsVerificationMessage = registerOutput<String>('smsVerificationMessage');
    softwareTokenMfaConfiguration = registerOutput<UserPoolSoftwareTokenMfaConfiguration?>('softwareTokenMfaConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolSoftwareTokenMfaConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    userAttributeUpdateSettings = registerOutput<UserPoolUserAttributeUpdateSettings?>('userAttributeUpdateSettings', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolUserAttributeUpdateSettings.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    userPoolAddOns = registerOutput<UserPoolUserPoolAddOns?>('userPoolAddOns', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolUserPoolAddOns.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    userPoolTier = registerOutput<String>('userPoolTier');
    usernameAttributes = registerOutput<List<String>?>('usernameAttributes', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    usernameConfiguration = registerOutput<UserPoolUsernameConfiguration>('usernameConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolUsernameConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    verificationMessageTemplate = registerOutput<UserPoolVerificationMessageTemplate>('verificationMessageTemplate', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolVerificationMessageTemplate.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    webAuthnConfiguration = registerOutput<UserPoolWebAuthnConfiguration?>('webAuthnConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolWebAuthnConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
  }

  /// Creates a typed reference to an existing [UserPool] resource.
  UserPool.reference(String urn)
    : super(
        'aws:cognito/userPool:UserPool',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    accountRecoverySetting = registerOutput<UserPoolAccountRecoverySetting?>('accountRecoverySetting', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolAccountRecoverySetting.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    adminCreateUserConfig = registerOutput<UserPoolAdminCreateUserConfig>('adminCreateUserConfig', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolAdminCreateUserConfig.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    aliasAttributes = registerOutput<List<String>?>('aliasAttributes', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    arn = registerOutput<String>('arn');
    autoVerifiedAttributes = registerOutput<List<String>?>('autoVerifiedAttributes', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    creationDate = registerOutput<String>('creationDate');
    customDomain = registerOutput<String>('customDomain');
    deletionProtection = registerOutput<String?>('deletionProtection');
    deviceConfiguration = registerOutput<UserPoolDeviceConfiguration?>('deviceConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolDeviceConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    domain = registerOutput<String>('domain');
    emailConfiguration = registerOutput<UserPoolEmailConfiguration?>('emailConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolEmailConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    emailMfaConfiguration = registerOutput<UserPoolEmailMfaConfiguration?>('emailMfaConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolEmailMfaConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    emailVerificationMessage = registerOutput<String>('emailVerificationMessage');
    emailVerificationSubject = registerOutput<String>('emailVerificationSubject');
    endpoint = registerOutput<String>('endpoint');
    estimatedNumberOfUsers = registerOutput<int>('estimatedNumberOfUsers');
    lambdaConfig = registerOutput<UserPoolLambdaConfig?>('lambdaConfig', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolLambdaConfig.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    lastModifiedDate = registerOutput<String>('lastModifiedDate');
    mfaConfiguration = registerOutput<String?>('mfaConfiguration');
    this.name = registerOutput<String>('name');
    passwordPolicy = registerOutput<UserPoolPasswordPolicy>('passwordPolicy', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolPasswordPolicy.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    schemas = registerOutput<List<UserPoolSchema>?>('schemas', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<UserPoolSchema>(guardedValue, (value) => UserPoolSchema.fromMap((value as Map).cast<String, dynamic>())); });
    signInPolicy = registerOutput<UserPoolSignInPolicy>('signInPolicy', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolSignInPolicy.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    smsAuthenticationMessage = registerOutput<String?>('smsAuthenticationMessage');
    smsConfiguration = registerOutput<UserPoolSmsConfiguration>('smsConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolSmsConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    smsVerificationMessage = registerOutput<String>('smsVerificationMessage');
    softwareTokenMfaConfiguration = registerOutput<UserPoolSoftwareTokenMfaConfiguration?>('softwareTokenMfaConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolSoftwareTokenMfaConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    userAttributeUpdateSettings = registerOutput<UserPoolUserAttributeUpdateSettings?>('userAttributeUpdateSettings', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolUserAttributeUpdateSettings.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    userPoolAddOns = registerOutput<UserPoolUserPoolAddOns?>('userPoolAddOns', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolUserPoolAddOns.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    userPoolTier = registerOutput<String>('userPoolTier');
    usernameAttributes = registerOutput<List<String>?>('usernameAttributes', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    usernameConfiguration = registerOutput<UserPoolUsernameConfiguration>('usernameConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolUsernameConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    verificationMessageTemplate = registerOutput<UserPoolVerificationMessageTemplate>('verificationMessageTemplate', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolVerificationMessageTemplate.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    webAuthnConfiguration = registerOutput<UserPoolWebAuthnConfiguration?>('webAuthnConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return UserPoolWebAuthnConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
  }
}

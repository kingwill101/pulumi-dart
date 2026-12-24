import 'package:pulumi/pulumi.dart' as pulumi;

import 'email_channel_args.dart';
import 'email_channel_state.dart';

/// &gt; **NOTE:** This resource is deprecated. AWS End User Messaging email features are being discontinued on October 30, 2026. Migrate to Amazon SES using `aws.ses.DomainIdentity`, `aws.sesv2.EmailIdentity`, and related SES/SESv2 resources. See the [AWS End User Messaging migration guide](https://docs.aws.amazon.com/pinpoint/latest/userguide/migrate.html) for details.
///
/// Provides an End User Messaging Email Channel resource.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const app = new aws.pinpoint.App("app", {});
/// const assumeRole = aws.iam.getPolicyDocument({
///     statements: [{
///         principals: [{
///             type: "Service",
///             identifiers: ["pinpoint.amazonaws.com"],
///         }],
///         effect: "Allow",
///         actions: ["sts:AssumeRole"],
///     }],
/// });
/// const role = new aws.iam.Role("role", {assumeRolePolicy: assumeRole.then(assumeRole => assumeRole.json)});
/// const email = new aws.pinpoint.EmailChannel("email", {
///     applicationId: app.applicationId,
///     fromAddress: "user@example.com",
///     roleArn: role.arn,
/// });
/// const identity = new aws.ses.DomainIdentity("identity", {domain: "example.com"});
/// const rolePolicy = aws.iam.getPolicyDocument({
///     statements: [{
///         effect: "Allow",
///         actions: [
///             "mobileanalytics:PutEvents",
///             "mobileanalytics:PutItems",
///         ],
///         resources: ["*"],
///     }],
/// });
/// const rolePolicyRolePolicy = new aws.iam.RolePolicy("role_policy", {
///     name: "role_policy",
///     role: role.id,
///     policy: rolePolicy.then(rolePolicy => rolePolicy.json),
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// app = aws.pinpoint.App("app")
/// assume_role = aws.iam.get_policy_document(statements=[{
///     "principals": [{
///         "type": "Service",
///         "identifiers": ["pinpoint.amazonaws.com"],
///     }],
///     "effect": "Allow",
///     "actions": ["sts:AssumeRole"],
/// }])
/// role = aws.iam.Role("role", assume_role_policy=assume_role.json)
/// email = aws.pinpoint.EmailChannel("email",
///     application_id=app.application_id,
///     from_address="user@example.com",
///     role_arn=role.arn)
/// identity = aws.ses.DomainIdentity("identity", domain="example.com")
/// role_policy = aws.iam.get_policy_document(statements=[{
///     "effect": "Allow",
///     "actions": [
///         "mobileanalytics:PutEvents",
///         "mobileanalytics:PutItems",
///     ],
///     "resources": ["*"],
/// }])
/// role_policy_role_policy = aws.iam.RolePolicy("role_policy",
///     name="role_policy",
///     role=role.id,
///     policy=role_policy.json)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var app = new Aws.Pinpoint.App("app");
///
///     var assumeRole = Aws.Iam.GetPolicyDocument.Invoke(new()
///     {
///         Statements = new[]
///         {
///             new Aws.Iam.Inputs.GetPolicyDocumentStatementInputArgs
///             {
///                 Principals = new[]
///                 {
///                     new Aws.Iam.Inputs.GetPolicyDocumentStatementPrincipalInputArgs
///                     {
///                         Type = "Service",
///                         Identifiers = new[]
///                         {
///                             "pinpoint.amazonaws.com",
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
///     var role = new Aws.Iam.Role("role", new()
///     {
///         AssumeRolePolicy = assumeRole.Apply(getPolicyDocumentResult => getPolicyDocumentResult.Json),
///     });
///
///     var email = new Aws.Pinpoint.EmailChannel("email", new()
///     {
///         ApplicationId = app.ApplicationId,
///         FromAddress = "user@example.com",
///         RoleArn = role.Arn,
///     });
///
///     var identity = new Aws.Ses.DomainIdentity("identity", new()
///     {
///         Domain = "example.com",
///     });
///
///     var rolePolicy = Aws.Iam.GetPolicyDocument.Invoke(new()
///     {
///         Statements = new[]
///         {
///             new Aws.Iam.Inputs.GetPolicyDocumentStatementInputArgs
///             {
///                 Effect = "Allow",
///                 Actions = new[]
///                 {
///                     "mobileanalytics:PutEvents",
///                     "mobileanalytics:PutItems",
///                 },
///                 Resources = new[]
///                 {
///                     "*",
///                 },
///             },
///         },
///     });
///
///     var rolePolicyRolePolicy = new Aws.Iam.RolePolicy("role_policy", new()
///     {
///         Name = "role_policy",
///         Role = role.Id,
///         Policy = rolePolicy.Apply(getPolicyDocumentResult => getPolicyDocumentResult.Json),
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/iam"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/pinpoint"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ses"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		app, err := pinpoint.NewApp(ctx, "app", nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		assumeRole, err := iam.GetPolicyDocument(ctx, &iam.GetPolicyDocumentArgs{
/// 			Statements: []iam.GetPolicyDocumentStatement{
/// 				{
/// 					Principals: []iam.GetPolicyDocumentStatementPrincipal{
/// 						{
/// 							Type: "Service",
/// 							Identifiers: []string{
/// 								"pinpoint.amazonaws.com",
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
/// 		role, err := iam.NewRole(ctx, "role", &iam.RoleArgs{
/// 			AssumeRolePolicy: pulumi.String(assumeRole.Json),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = pinpoint.NewEmailChannel(ctx, "email", &pinpoint.EmailChannelArgs{
/// 			ApplicationId: app.ApplicationId,
/// 			FromAddress:   pulumi.String("user@example.com"),
/// 			RoleArn:       role.Arn,
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = ses.NewDomainIdentity(ctx, "identity", &ses.DomainIdentityArgs{
/// 			Domain: pulumi.String("example.com"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		rolePolicy, err := iam.GetPolicyDocument(ctx, &iam.GetPolicyDocumentArgs{
/// 			Statements: []iam.GetPolicyDocumentStatement{
/// 				{
/// 					Effect: pulumi.StringRef("Allow"),
/// 					Actions: []string{
/// 						"mobileanalytics:PutEvents",
/// 						"mobileanalytics:PutItems",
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
/// 		_, err = iam.NewRolePolicy(ctx, "role_policy", &iam.RolePolicyArgs{
/// 			Name:   pulumi.String("role_policy"),
/// 			Role:   role.ID(),
/// 			Policy: pulumi.String(rolePolicy.Json),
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
///     principals {
///       type        = "Service"
///       identifiers = ["pinpoint.amazonaws.com"]
///     }
///     effect  = "Allow"
///     actions = ["sts:AssumeRole"]
///   }
/// }
/// data "aws_iam_policy_document" "rolePolicy" {
///   statement {
///     effect    = "Allow"
///     actions   = ["mobileanalytics:PutEvents", "mobileanalytics:PutItems"]
///     resources = ["*"]
///   }
/// }
///
/// resource "aws_pinpoint_email_channel" "email" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   application_id = aws_pinpoint_app.app.application_id
///   from_address   = "user@example.com"
///   role_arn       = aws_iam_role.role.arn
/// }
/// resource "aws_pinpoint_app" "app" {
///   lifecycle {
///     create_before_destroy = true
///   }
/// }
/// resource "aws_ses_domain_identity" "identity" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   domain = "example.com"
/// }
/// resource "aws_iam_role" "role" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   assume_role_policy = data.aws_iam_policy_document.assumeRole.json
/// }
/// resource "aws_iam_role_policy" "role_policy" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name   = "role_policy"
///   role   = aws_iam_role.role.id
///   policy = data.aws_iam_policy_document.rolePolicy.json
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.pinpoint.App;
/// import com.pulumi.aws.iam.IamFunctions;
/// import com.pulumi.aws.iam.inputs.GetPolicyDocumentArgs;
/// import com.pulumi.aws.iam.inputs.GetPolicyDocumentStatementArgs;
/// import com.pulumi.aws.iam.inputs.GetPolicyDocumentStatementPrincipalArgs;
/// import com.pulumi.aws.iam.Role;
/// import com.pulumi.aws.iam.RoleArgs;
/// import com.pulumi.aws.pinpoint.EmailChannel;
/// import com.pulumi.aws.pinpoint.EmailChannelArgs;
/// import com.pulumi.aws.ses.DomainIdentity;
/// import com.pulumi.aws.ses.DomainIdentityArgs;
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
///         var app = new App("app");
///
///         final var assumeRole = IamFunctions.getPolicyDocument(GetPolicyDocumentArgs.builder()
///             .statements(GetPolicyDocumentStatementArgs.builder()
///                 .principals(GetPolicyDocumentStatementPrincipalArgs.builder()
///                     .type("Service")
///                     .identifiers("pinpoint.amazonaws.com")
///                     .build())
///                 .effect("Allow")
///                 .actions("sts:AssumeRole")
///                 .build())
///             .build());
///
///         var role = new Role("role", RoleArgs.builder()
///             .assumeRolePolicy(assumeRole.json())
///             .build());
///
///         var email = new EmailChannel("email", EmailChannelArgs.builder()
///             .applicationId(app.applicationId())
///             .fromAddress("user@example.com")
///             .roleArn(role.arn())
///             .build());
///
///         var identity = new DomainIdentity("identity", DomainIdentityArgs.builder()
///             .domain("example.com")
///             .build());
///
///         final var rolePolicy = IamFunctions.getPolicyDocument(GetPolicyDocumentArgs.builder()
///             .statements(GetPolicyDocumentStatementArgs.builder()
///                 .effect("Allow")
///                 .actions(
///                     "mobileanalytics:PutEvents",
///                     "mobileanalytics:PutItems")
///                 .resources("*")
///                 .build())
///             .build());
///
///         var rolePolicyRolePolicy = new RolePolicy("rolePolicyRolePolicy", RolePolicyArgs.builder()
///             .name("role_policy")
///             .role(role.id())
///             .policy(rolePolicy.json())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   email:
///     type: aws:pinpoint:EmailChannel
///     properties:
///       applicationId: ${app.applicationId}
///       fromAddress: user@example.com
///       roleArn: ${role.arn}
///   app:
///     type: aws:pinpoint:App
///   identity:
///     type: aws:ses:DomainIdentity
///     properties:
///       domain: example.com
///   role:
///     type: aws:iam:Role
///     properties:
///       assumeRolePolicy: ${assumeRole.json}
///   rolePolicyRolePolicy:
///     type: aws:iam:RolePolicy
///     name: role_policy
///     properties:
///       name: role_policy
///       role: ${role.id}
///       policy: ${rolePolicy.json}
/// variables:
///   assumeRole:
///     fn::invoke:
///       function: aws:iam:getPolicyDocument
///       arguments:
///         statements:
///           - principals:
///               - type: Service
///                 identifiers:
///                   - pinpoint.amazonaws.com
///             effect: Allow
///             actions:
///               - sts:AssumeRole
///   rolePolicy:
///     fn::invoke:
///       function: aws:iam:getPolicyDocument
///       arguments:
///         statements:
///           - effect: Allow
///             actions:
///               - mobileanalytics:PutEvents
///               - mobileanalytics:PutItems
///             resources:
///               - '*'
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import End User Messaging Email Channel using the `application-id`. For example:
///
/// ```sh
/// $ pulumi import aws:pinpoint/emailChannel:EmailChannel email application-id
/// ```
class EmailChannel extends pulumi.CustomResource {
  /// Application ID.
  late final pulumi.Output<String> applicationId;

  /// ARN of the Amazon SES configuration set that you want to apply to messages that you send through the channel.
  late final pulumi.Output<String?> configurationSet;

  /// Whether the channel is enabled or disabled. Defaults to `true`.
  late final pulumi.Output<bool?> enabled;

  /// Email address used to send emails from. You can use email only (`user@example.com`) or friendly address (`User &lt;user@example.com&gt;`). This field comply with [RFC 5322](https://www.ietf.org/rfc/rfc5322.txt).
  late final pulumi.Output<String> fromAddress;

  /// ARN of an identity verified with SES.
  late final pulumi.Output<String> identity;

  /// (**Deprecated**) Messages per second that can be sent.
  late final pulumi.Output<int> messagesPerSecond;

  /// ARN of an IAM role for AWS End User Messaging to use to send email from your campaigns or journeys through Amazon SES.
  late final pulumi.Output<String?> orchestrationSendingRoleArn;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// ARN of an IAM Role used to submit events to Mobile Analytics' event ingestion service.
  late final pulumi.Output<String?> roleArn;

  /// Creates a new [EmailChannel].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [EmailChannel]. {@macro pulumi_pinpoint_email_channel_email_channel_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  EmailChannel(
    String name, {
    EmailChannelArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:pinpoint/emailChannel:EmailChannel',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    applicationId = registerOutput<String>('applicationId');
    configurationSet = registerOutput<String?>('configurationSet');
    enabled = registerOutput<bool?>('enabled');
    fromAddress = registerOutput<String>('fromAddress');
    identity = registerOutput<String>('identity');
    messagesPerSecond = registerOutput<int>('messagesPerSecond');
    orchestrationSendingRoleArn = registerOutput<String?>(
      'orchestrationSendingRoleArn',
    );
    region = registerOutput<String>('region');
    roleArn = registerOutput<String?>('roleArn');
  }

  /// Gets an existing [EmailChannel] resource's state with the given [name] and [id].
  static EmailChannel get(
    String name,
    pulumi.Input<String> id, {
    EmailChannelState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return EmailChannel._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  EmailChannel._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:pinpoint/emailChannel:EmailChannel',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    applicationId = registerOutput<String>('applicationId');
    configurationSet = registerOutput<String?>('configurationSet');
    enabled = registerOutput<bool?>('enabled');
    fromAddress = registerOutput<String>('fromAddress');
    identity = registerOutput<String>('identity');
    messagesPerSecond = registerOutput<int>('messagesPerSecond');
    orchestrationSendingRoleArn = registerOutput<String?>(
      'orchestrationSendingRoleArn',
    );
    region = registerOutput<String>('region');
    roleArn = registerOutput<String?>('roleArn');
  }

  /// Creates a typed reference to an existing [EmailChannel] resource.
  EmailChannel.reference(String urn)
    : super(
        'aws:pinpoint/emailChannel:EmailChannel',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    applicationId = registerOutput<String>('applicationId');
    configurationSet = registerOutput<String?>('configurationSet');
    enabled = registerOutput<bool?>('enabled');
    fromAddress = registerOutput<String>('fromAddress');
    identity = registerOutput<String>('identity');
    messagesPerSecond = registerOutput<int>('messagesPerSecond');
    orchestrationSendingRoleArn = registerOutput<String?>(
      'orchestrationSendingRoleArn',
    );
    region = registerOutput<String>('region');
    roleArn = registerOutput<String?>('roleArn');
  }
}

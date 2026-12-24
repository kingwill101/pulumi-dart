import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_authority_args.dart';
import 'certificate_authority_certificate_authority_configuration.dart';
import 'certificate_authority_revocation_configuration.dart';
import 'certificate_authority_state.dart';

/// Provides a resource to manage AWS Certificate Manager Private Certificate Authorities (ACM PCA Certificate Authorities).
///
/// &gt; **NOTE:** Creating this resource will leave the certificate authority in a `PENDING_CERTIFICATE` status, which means it cannot yet issue certificates. To complete this setup, you must fully sign the certificate authority CSR available in the `certificateSigningRequest` attribute. The `aws.acmpca.CertificateAuthorityCertificate` resource can be used for this purpose.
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
/// const example = new aws.acmpca.CertificateAuthority("example", {
///     certificateAuthorityConfiguration: {
///         subject: {
///             commonName: "example.com",
///         },
///         keyAlgorithm: "RSA_4096",
///         signingAlgorithm: "SHA512WITHRSA",
///     },
///     permanentDeletionTimeInDays: 7,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.acmpca.CertificateAuthority("example",
///     certificate_authority_configuration={
///         "subject": {
///             "common_name": "example.com",
///         },
///         "key_algorithm": "RSA_4096",
///         "signing_algorithm": "SHA512WITHRSA",
///     },
///     permanent_deletion_time_in_days=7)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Acmpca.CertificateAuthority("example", new()
///     {
///         CertificateAuthorityConfiguration = new Aws.Acmpca.Inputs.CertificateAuthorityCertificateAuthorityConfigurationArgs
///         {
///             Subject = new Aws.Acmpca.Inputs.CertificateAuthorityCertificateAuthorityConfigurationSubjectArgs
///             {
///                 CommonName = "example.com",
///             },
///             KeyAlgorithm = "RSA_4096",
///             SigningAlgorithm = "SHA512WITHRSA",
///         },
///         PermanentDeletionTimeInDays = 7,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/acmpca"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := acmpca.NewCertificateAuthority(ctx, "example", &acmpca.CertificateAuthorityArgs{
/// 			CertificateAuthorityConfiguration: &acmpca.CertificateAuthorityCertificateAuthorityConfigurationArgs{
/// 				Subject: &acmpca.CertificateAuthorityCertificateAuthorityConfigurationSubjectArgs{
/// 					CommonName: pulumi.String("example.com"),
/// 				},
/// 				KeyAlgorithm:     pulumi.String("RSA_4096"),
/// 				SigningAlgorithm: pulumi.String("SHA512WITHRSA"),
/// 			},
/// 			PermanentDeletionTimeInDays: pulumi.Int(7),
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
/// resource "aws_acmpca_certificate_authority" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   certificate_authority_configuration {
///     subject {
///       common_name = "example.com"
///     }
///     key_algorithm     = "RSA_4096"
///     signing_algorithm = "SHA512WITHRSA"
///   }
///   permanent_deletion_time_in_days = 7
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.acmpca.CertificateAuthority;
/// import com.pulumi.aws.acmpca.CertificateAuthorityArgs;
/// import com.pulumi.aws.acmpca.inputs.CertificateAuthorityCertificateAuthorityConfigurationArgs;
/// import com.pulumi.aws.acmpca.inputs.CertificateAuthorityCertificateAuthorityConfigurationSubjectArgs;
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
///         var example = new CertificateAuthority("example", CertificateAuthorityArgs.builder()
///             .certificateAuthorityConfiguration(CertificateAuthorityCertificateAuthorityConfigurationArgs.builder()
///                 .subject(CertificateAuthorityCertificateAuthorityConfigurationSubjectArgs.builder()
///                     .commonName("example.com")
///                     .build())
///                 .keyAlgorithm("RSA_4096")
///                 .signingAlgorithm("SHA512WITHRSA")
///                 .build())
///             .permanentDeletionTimeInDays(7)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:acmpca:CertificateAuthority
///     properties:
///       certificateAuthorityConfiguration:
///         subject:
///           commonName: example.com
///         keyAlgorithm: RSA_4096
///         signingAlgorithm: SHA512WITHRSA
///       permanentDeletionTimeInDays: 7
/// ```
///
///
/// ### Short-lived certificate
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.acmpca.CertificateAuthority("example", {
///     certificateAuthorityConfiguration: {
///         subject: {
///             commonName: "example.com",
///         },
///         keyAlgorithm: "RSA_4096",
///         signingAlgorithm: "SHA512WITHRSA",
///     },
///     usageMode: "SHORT_LIVED_CERTIFICATE",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.acmpca.CertificateAuthority("example",
///     certificate_authority_configuration={
///         "subject": {
///             "common_name": "example.com",
///         },
///         "key_algorithm": "RSA_4096",
///         "signing_algorithm": "SHA512WITHRSA",
///     },
///     usage_mode="SHORT_LIVED_CERTIFICATE")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Acmpca.CertificateAuthority("example", new()
///     {
///         CertificateAuthorityConfiguration = new Aws.Acmpca.Inputs.CertificateAuthorityCertificateAuthorityConfigurationArgs
///         {
///             Subject = new Aws.Acmpca.Inputs.CertificateAuthorityCertificateAuthorityConfigurationSubjectArgs
///             {
///                 CommonName = "example.com",
///             },
///             KeyAlgorithm = "RSA_4096",
///             SigningAlgorithm = "SHA512WITHRSA",
///         },
///         UsageMode = "SHORT_LIVED_CERTIFICATE",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/acmpca"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := acmpca.NewCertificateAuthority(ctx, "example", &acmpca.CertificateAuthorityArgs{
/// 			CertificateAuthorityConfiguration: &acmpca.CertificateAuthorityCertificateAuthorityConfigurationArgs{
/// 				Subject: &acmpca.CertificateAuthorityCertificateAuthorityConfigurationSubjectArgs{
/// 					CommonName: pulumi.String("example.com"),
/// 				},
/// 				KeyAlgorithm:     pulumi.String("RSA_4096"),
/// 				SigningAlgorithm: pulumi.String("SHA512WITHRSA"),
/// 			},
/// 			UsageMode: pulumi.String("SHORT_LIVED_CERTIFICATE"),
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
/// resource "aws_acmpca_certificate_authority" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   certificate_authority_configuration {
///     subject {
///       common_name = "example.com"
///     }
///     key_algorithm     = "RSA_4096"
///     signing_algorithm = "SHA512WITHRSA"
///   }
///   usage_mode = "SHORT_LIVED_CERTIFICATE"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.acmpca.CertificateAuthority;
/// import com.pulumi.aws.acmpca.CertificateAuthorityArgs;
/// import com.pulumi.aws.acmpca.inputs.CertificateAuthorityCertificateAuthorityConfigurationArgs;
/// import com.pulumi.aws.acmpca.inputs.CertificateAuthorityCertificateAuthorityConfigurationSubjectArgs;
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
///         var example = new CertificateAuthority("example", CertificateAuthorityArgs.builder()
///             .certificateAuthorityConfiguration(CertificateAuthorityCertificateAuthorityConfigurationArgs.builder()
///                 .subject(CertificateAuthorityCertificateAuthorityConfigurationSubjectArgs.builder()
///                     .commonName("example.com")
///                     .build())
///                 .keyAlgorithm("RSA_4096")
///                 .signingAlgorithm("SHA512WITHRSA")
///                 .build())
///             .usageMode("SHORT_LIVED_CERTIFICATE")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:acmpca:CertificateAuthority
///     properties:
///       certificateAuthorityConfiguration:
///         subject:
///           commonName: example.com
///         keyAlgorithm: RSA_4096
///         signingAlgorithm: SHA512WITHRSA
///       usageMode: SHORT_LIVED_CERTIFICATE
/// ```
///
///
/// ### Enable Certificate Revocation List
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.s3.Bucket("example", {
///     bucket: "example",
///     forceDestroy: true,
/// });
/// const acmpcaBucketAccess = aws.iam.getPolicyDocumentOutput({
///     statements: [{
///         principals: [{
///             identifiers: ["acm-pca.amazonaws.com"],
///             type: "Service",
///         }],
///         actions: [
///             "s3:GetBucketAcl",
///             "s3:GetBucketLocation",
///             "s3:PutObject",
///             "s3:PutObjectAcl",
///         ],
///         resources: [
///             example.arn,
///             pulumi.interpolate`${example.arn}/*`,
///         ],
///     }],
/// });
/// const exampleBucketPolicy = new aws.s3.BucketPolicy("example", {
///     bucket: example.id,
///     policy: acmpcaBucketAccess.json,
/// });
/// const exampleCertificateAuthority = new aws.acmpca.CertificateAuthority("example", {
///     certificateAuthorityConfiguration: {
///         subject: {
///             commonName: "example.com",
///         },
///         keyAlgorithm: "RSA_4096",
///         signingAlgorithm: "SHA512WITHRSA",
///     },
///     revocationConfiguration: {
///         crlConfiguration: {
///             customCname: "crl.example.com",
///             enabled: true,
///             expirationInDays: 7,
///             s3BucketName: example.id,
///             s3ObjectAcl: "BUCKET_OWNER_FULL_CONTROL",
///         },
///     },
/// }, {
///     dependsOn: [exampleBucketPolicy],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.s3.Bucket("example",
///     bucket="example",
///     force_destroy=True)
/// acmpca_bucket_access = aws.iam.get_policy_document_output(statements=[{
///     "principals": [{
///         "identifiers": ["acm-pca.amazonaws.com"],
///         "type": "Service",
///     }],
///     "actions": [
///         "s3:GetBucketAcl",
///         "s3:GetBucketLocation",
///         "s3:PutObject",
///         "s3:PutObjectAcl",
///     ],
///     "resources": [
///         example.arn,
///         example.arn.apply(lambda arn: f"{arn}/*"),
///     ],
/// }])
/// example_bucket_policy = aws.s3.BucketPolicy("example",
///     bucket=example.id,
///     policy=acmpca_bucket_access.json)
/// example_certificate_authority = aws.acmpca.CertificateAuthority("example",
///     certificate_authority_configuration={
///         "subject": {
///             "common_name": "example.com",
///         },
///         "key_algorithm": "RSA_4096",
///         "signing_algorithm": "SHA512WITHRSA",
///     },
///     revocation_configuration={
///         "crl_configuration": {
///             "custom_cname": "crl.example.com",
///             "enabled": True,
///             "expiration_in_days": 7,
///             "s3_bucket_name": example.id,
///             "s3_object_acl": "BUCKET_OWNER_FULL_CONTROL",
///         },
///     },
///     opts = pulumi.ResourceOptions(depends_on=[example_bucket_policy]))
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.S3.Bucket("example", new()
///     {
///         BucketName = "example",
///         ForceDestroy = true,
///     });
///
///     var acmpcaBucketAccess = Aws.Iam.GetPolicyDocument.Invoke(new()
///     {
///         Statements = new[]
///         {
///             new Aws.Iam.Inputs.GetPolicyDocumentStatementInputArgs
///             {
///                 Principals = new[]
///                 {
///                     new Aws.Iam.Inputs.GetPolicyDocumentStatementPrincipalInputArgs
///                     {
///                         Identifiers = new[]
///                         {
///                             "acm-pca.amazonaws.com",
///                         },
///                         Type = "Service",
///                     },
///                 },
///                 Actions = new[]
///                 {
///                     "s3:GetBucketAcl",
///                     "s3:GetBucketLocation",
///                     "s3:PutObject",
///                     "s3:PutObjectAcl",
///                 },
///                 Resources = new[]
///                 {
///                     example.Arn,
///                     $"{example.Arn}/*",
///                 },
///             },
///         },
///     });
///
///     var exampleBucketPolicy = new Aws.S3.BucketPolicy("example", new()
///     {
///         Bucket = example.Id,
///         Policy = acmpcaBucketAccess.Apply(getPolicyDocumentResult => getPolicyDocumentResult.Json),
///     });
///
///     var exampleCertificateAuthority = new Aws.Acmpca.CertificateAuthority("example", new()
///     {
///         CertificateAuthorityConfiguration = new Aws.Acmpca.Inputs.CertificateAuthorityCertificateAuthorityConfigurationArgs
///         {
///             Subject = new Aws.Acmpca.Inputs.CertificateAuthorityCertificateAuthorityConfigurationSubjectArgs
///             {
///                 CommonName = "example.com",
///             },
///             KeyAlgorithm = "RSA_4096",
///             SigningAlgorithm = "SHA512WITHRSA",
///         },
///         RevocationConfiguration = new Aws.Acmpca.Inputs.CertificateAuthorityRevocationConfigurationArgs
///         {
///             CrlConfiguration = new Aws.Acmpca.Inputs.CertificateAuthorityRevocationConfigurationCrlConfigurationArgs
///             {
///                 CustomCname = "crl.example.com",
///                 Enabled = true,
///                 ExpirationInDays = 7,
///                 S3BucketName = example.Id,
///                 S3ObjectAcl = "BUCKET_OWNER_FULL_CONTROL",
///             },
///         },
///     }, new CustomResourceOptions
///     {
///         DependsOn =
///         {
///             exampleBucketPolicy,
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"fmt"
///
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/acmpca"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/iam"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/s3"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := s3.NewBucket(ctx, "example", &s3.BucketArgs{
/// 			Bucket:       pulumi.String("example"),
/// 			ForceDestroy: pulumi.Bool(true),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		acmpcaBucketAccess := iam.GetPolicyDocumentOutput(ctx, iam.GetPolicyDocumentOutputArgs{
/// 			Statements: iam.GetPolicyDocumentStatementArray{
/// 				&iam.GetPolicyDocumentStatementArgs{
/// 					Principals: iam.GetPolicyDocumentStatementPrincipalArray{
/// 						&iam.GetPolicyDocumentStatementPrincipalArgs{
/// 							Identifiers: pulumi.StringArray{
/// 								pulumi.String("acm-pca.amazonaws.com"),
/// 							},
/// 							Type: pulumi.String("Service"),
/// 						},
/// 					},
/// 					Actions: pulumi.StringArray{
/// 						pulumi.String("s3:GetBucketAcl"),
/// 						pulumi.String("s3:GetBucketLocation"),
/// 						pulumi.String("s3:PutObject"),
/// 						pulumi.String("s3:PutObjectAcl"),
/// 					},
/// 					Resources: pulumi.StringArray{
/// 						example.Arn,
/// 						example.Arn.ApplyT(func(arn string) (string, error) {
/// 							return fmt.Sprintf("%v/*", arn), nil
/// 						}).(pulumi.StringOutput),
/// 					},
/// 				},
/// 			},
/// 		}, nil)
/// 		exampleBucketPolicy, err := s3.NewBucketPolicy(ctx, "example", &s3.BucketPolicyArgs{
/// 			Bucket: example.ID(),
/// 			Policy: acmpcaBucketAccess.Json(),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = acmpca.NewCertificateAuthority(ctx, "example", &acmpca.CertificateAuthorityArgs{
/// 			CertificateAuthorityConfiguration: &acmpca.CertificateAuthorityCertificateAuthorityConfigurationArgs{
/// 				Subject: &acmpca.CertificateAuthorityCertificateAuthorityConfigurationSubjectArgs{
/// 					CommonName: pulumi.String("example.com"),
/// 				},
/// 				KeyAlgorithm:     pulumi.String("RSA_4096"),
/// 				SigningAlgorithm: pulumi.String("SHA512WITHRSA"),
/// 			},
/// 			RevocationConfiguration: &acmpca.CertificateAuthorityRevocationConfigurationArgs{
/// 				CrlConfiguration: &acmpca.CertificateAuthorityRevocationConfigurationCrlConfigurationArgs{
/// 					CustomCname:      pulumi.String("crl.example.com"),
/// 					Enabled:          pulumi.Bool(true),
/// 					ExpirationInDays: pulumi.Int(7),
/// 					S3BucketName:     example.ID(),
/// 					S3ObjectAcl:      pulumi.String("BUCKET_OWNER_FULL_CONTROL"),
/// 				},
/// 			},
/// 		}, pulumi.DependsOn([]pulumi.Resource{
/// 			exampleBucketPolicy,
/// 		}))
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
/// data "aws_iam_policy_document" "acmpcaBucketAccess" {
///   statement {
///     principals {
///       identifiers = ["acm-pca.amazonaws.com"]
///       type        = "Service"
///     }
///     actions   = ["s3:GetBucketAcl", "s3:GetBucketLocation", "s3:PutObject", "s3:PutObjectAcl"]
///     resources = [aws_s3_bucket.example.arn, "${aws_s3_bucket.example.arn}/*"]
///   }
/// }
///
/// resource "aws_s3_bucket" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   bucket        = "example"
///   force_destroy = true
/// }
/// resource "aws_s3_bucket_policy" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   bucket = aws_s3_bucket.example.id
///   policy = data.aws_iam_policy_document.acmpcaBucketAccess.json
/// }
/// resource "aws_acmpca_certificate_authority" "example" {
///   depends_on = [aws_s3_bucket_policy.example]
///   lifecycle {
///     create_before_destroy = true
///   }
///   certificate_authority_configuration {
///     subject {
///       common_name = "example.com"
///     }
///     key_algorithm     = "RSA_4096"
///     signing_algorithm = "SHA512WITHRSA"
///   }
///   revocation_configuration {
///     crl_configuration {
///       custom_cname       = "crl.example.com"
///       enabled            = true
///       expiration_in_days = 7
///       s3_bucket_name     = aws_s3_bucket.example.id
///       s3_object_acl      = "BUCKET_OWNER_FULL_CONTROL"
///     }
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.s3.Bucket;
/// import com.pulumi.aws.s3.BucketArgs;
/// import com.pulumi.aws.iam.IamFunctions;
/// import com.pulumi.aws.iam.inputs.GetPolicyDocumentArgs;
/// import com.pulumi.aws.iam.inputs.GetPolicyDocumentStatementArgs;
/// import com.pulumi.aws.iam.inputs.GetPolicyDocumentStatementPrincipalArgs;
/// import com.pulumi.aws.s3.BucketPolicy;
/// import com.pulumi.aws.s3.BucketPolicyArgs;
/// import com.pulumi.aws.acmpca.CertificateAuthority;
/// import com.pulumi.aws.acmpca.CertificateAuthorityArgs;
/// import com.pulumi.aws.acmpca.inputs.CertificateAuthorityCertificateAuthorityConfigurationArgs;
/// import com.pulumi.aws.acmpca.inputs.CertificateAuthorityCertificateAuthorityConfigurationSubjectArgs;
/// import com.pulumi.aws.acmpca.inputs.CertificateAuthorityRevocationConfigurationArgs;
/// import com.pulumi.aws.acmpca.inputs.CertificateAuthorityRevocationConfigurationCrlConfigurationArgs;
/// import com.pulumi.resources.CustomResourceOptions;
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
///         var example = new Bucket("example", BucketArgs.builder()
///             .bucket("example")
///             .forceDestroy(true)
///             .build());
///
///         final var acmpcaBucketAccess = IamFunctions.getPolicyDocument(GetPolicyDocumentArgs.builder()
///             .statements(GetPolicyDocumentStatementArgs.builder()
///                 .principals(GetPolicyDocumentStatementPrincipalArgs.builder()
///                     .identifiers("acm-pca.amazonaws.com")
///                     .type("Service")
///                     .build())
///                 .actions(
///                     "s3:GetBucketAcl",
///                     "s3:GetBucketLocation",
///                     "s3:PutObject",
///                     "s3:PutObjectAcl")
///                 .resources(
///                     example.arn(),
///                     example.arn().applyValue(_arn -> String.format("%s/*", _arn)))
///                 .build())
///             .build());
///
///         var exampleBucketPolicy = new BucketPolicy("exampleBucketPolicy", BucketPolicyArgs.builder()
///             .bucket(example.id())
///             .policy(acmpcaBucketAccess.applyValue(_acmpcaBucketAccess -> _acmpcaBucketAccess.json()))
///             .build());
///
///         var exampleCertificateAuthority = new CertificateAuthority("exampleCertificateAuthority", CertificateAuthorityArgs.builder()
///             .certificateAuthorityConfiguration(CertificateAuthorityCertificateAuthorityConfigurationArgs.builder()
///                 .subject(CertificateAuthorityCertificateAuthorityConfigurationSubjectArgs.builder()
///                     .commonName("example.com")
///                     .build())
///                 .keyAlgorithm("RSA_4096")
///                 .signingAlgorithm("SHA512WITHRSA")
///                 .build())
///             .revocationConfiguration(CertificateAuthorityRevocationConfigurationArgs.builder()
///                 .crlConfiguration(CertificateAuthorityRevocationConfigurationCrlConfigurationArgs.builder()
///                     .customCname("crl.example.com")
///                     .enabled(true)
///                     .expirationInDays(7)
///                     .s3BucketName(example.id())
///                     .s3ObjectAcl("BUCKET_OWNER_FULL_CONTROL")
///                     .build())
///                 .build())
///             .build(), CustomResourceOptions.builder()
///                 .dependsOn(exampleBucketPolicy)
///                 .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:s3:Bucket
///     properties:
///       bucket: example
///       forceDestroy: true
///   exampleBucketPolicy:
///     type: aws:s3:BucketPolicy
///     name: example
///     properties:
///       bucket: ${example.id}
///       policy: ${acmpcaBucketAccess.json}
///   exampleCertificateAuthority:
///     type: aws:acmpca:CertificateAuthority
///     name: example
///     properties:
///       certificateAuthorityConfiguration:
///         subject:
///           commonName: example.com
///         keyAlgorithm: RSA_4096
///         signingAlgorithm: SHA512WITHRSA
///       revocationConfiguration:
///         crlConfiguration:
///           customCname: crl.example.com
///           enabled: true
///           expirationInDays: 7
///           s3BucketName: ${example.id}
///           s3ObjectAcl: BUCKET_OWNER_FULL_CONTROL
///     options:
///       dependsOn:
///         - ${exampleBucketPolicy}
/// variables:
///   acmpcaBucketAccess:
///     fn::invoke:
///       function: aws:iam:getPolicyDocument
///       arguments:
///         statements:
///           - principals:
///               - identifiers:
///                   - acm-pca.amazonaws.com
///                 type: Service
///             actions:
///               - s3:GetBucketAcl
///               - s3:GetBucketLocation
///               - s3:PutObject
///               - s3:PutObjectAcl
///             resources:
///               - ${example.arn}
///               - ${example.arn}/*
/// ```
///
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// - `arn` (String) ARN of the ACM PCA certificate authority.
///
///
/// Using `pulumi import`, import `aws.acmpca.CertificateAuthority` using the certificate authority ARN. For example:
///
/// ```sh
/// $ pulumi import aws:acmpca/certificateAuthority:CertificateAuthority example arn:aws:acm-pca:us-east-1:123456789012:certificate-authority/12345678-1234-1234-1234-123456789012
/// ```
class CertificateAuthority extends pulumi.CustomResource {
  /// ARN of the certificate authority.
  late final pulumi.Output<String> arn;

  /// Base64-encoded certificate authority (CA) certificate. Only available after the certificate authority certificate has been imported.
  late final pulumi.Output<String> certificate;

  /// Nested argument containing algorithms and certificate subject information. Defined below.
  late final pulumi.Output<
    CertificateAuthorityCertificateAuthorityConfiguration
  >
  certificateAuthorityConfiguration;

  /// Base64-encoded certificate chain that includes any intermediate certificates and chains up to root on-premises certificate that you used to sign your private CA certificate. The chain does not include your private CA certificate. Only available after the certificate authority certificate has been imported.
  late final pulumi.Output<String> certificateChain;

  /// The base64 PEM-encoded certificate signing request (CSR) for your private CA certificate.
  late final pulumi.Output<String> certificateSigningRequest;

  /// Whether the certificate authority is enabled or disabled. Defaults to `true`. Can only be disabled if the CA is in an `ACTIVE` state.
  late final pulumi.Output<bool?> enabled;

  /// Cryptographic key management compliance standard used for handling CA keys. Defaults to `FIPS_140_2_LEVEL_3_OR_HIGHER`. Valid values: `FIPS_140_2_LEVEL_3_OR_HIGHER` and `FIPS_140_2_LEVEL_2_OR_HIGHER`. Supported standard for each region can be found in the [Storage and security compliance of AWS Private CA private keys Documentation](https://docs.aws.amazon.com/privateca/latest/userguide/data-protection.html#private-keys).
  late final pulumi.Output<String> keyStorageSecurityStandard;

  /// Date and time after which the certificate authority is not valid. Only available after the certificate authority certificate has been imported.
  late final pulumi.Output<String> notAfter;

  /// Date and time before which the certificate authority is not valid. Only available after the certificate authority certificate has been imported.
  late final pulumi.Output<String> notBefore;

  /// Number of days to make a CA restorable after it has been deleted, must be between 7 to 30 days, with default to 30 days.
  late final pulumi.Output<int?> permanentDeletionTimeInDays;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Nested argument containing revocation configuration. Defined below.
  late final pulumi.Output<CertificateAuthorityRevocationConfiguration?>
  revocationConfiguration;

  /// Serial number of the certificate authority. Only available after the certificate authority certificate has been imported.
  late final pulumi.Output<String> serial;

  /// Key-value map of user-defined tags that are attached to the certificate authority. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Type of the certificate authority. Defaults to `SUBORDINATE`. Valid values: `ROOT` and `SUBORDINATE`.
  late final pulumi.Output<String?> type;

  /// Specifies whether the CA issues general-purpose certificates that typically require a revocation mechanism, or short-lived certificates that may optionally omit revocation because they expire quickly. Short-lived certificate validity is limited to seven days. Defaults to `GENERAL_PURPOSE`. Valid values: `GENERAL_PURPOSE` and `SHORT_LIVED_CERTIFICATE`.
  late final pulumi.Output<String> usageMode;

  /// Creates a new [CertificateAuthority].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [CertificateAuthority]. {@macro pulumi_acmpca_certificate_authority_certificate_authority_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  CertificateAuthority(
    String name, {
    CertificateAuthorityArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:acmpca/certificateAuthority:CertificateAuthority',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    certificate = registerOutput<String>('certificate');
    certificateAuthorityConfiguration =
        registerOutput<CertificateAuthorityCertificateAuthorityConfiguration>(
          'certificateAuthorityConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            CertificateAuthorityCertificateAuthorityConfiguration.fromMap,
          ),
        );
    certificateChain = registerOutput<String>('certificateChain');
    certificateSigningRequest = registerOutput<String>(
      'certificateSigningRequest',
    );
    enabled = registerOutput<bool?>('enabled');
    keyStorageSecurityStandard = registerOutput<String>(
      'keyStorageSecurityStandard',
    );
    notAfter = registerOutput<String>('notAfter');
    notBefore = registerOutput<String>('notBefore');
    permanentDeletionTimeInDays = registerOutput<int?>(
      'permanentDeletionTimeInDays',
    );
    region = registerOutput<String>('region');
    revocationConfiguration =
        registerOutput<CertificateAuthorityRevocationConfiguration?>(
          'revocationConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            CertificateAuthorityRevocationConfiguration.fromMap,
          ),
        );
    serial = registerOutput<String>('serial');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    type = registerOutput<String?>('type');
    usageMode = registerOutput<String>('usageMode');
  }

  /// Gets an existing [CertificateAuthority] resource's state with the given [name] and [id].
  static CertificateAuthority get(
    String name,
    pulumi.Input<String> id, {
    CertificateAuthorityState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return CertificateAuthority._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  CertificateAuthority._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:acmpca/certificateAuthority:CertificateAuthority',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    certificate = registerOutput<String>('certificate');
    certificateAuthorityConfiguration =
        registerOutput<CertificateAuthorityCertificateAuthorityConfiguration>(
          'certificateAuthorityConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            CertificateAuthorityCertificateAuthorityConfiguration.fromMap,
          ),
        );
    certificateChain = registerOutput<String>('certificateChain');
    certificateSigningRequest = registerOutput<String>(
      'certificateSigningRequest',
    );
    enabled = registerOutput<bool?>('enabled');
    keyStorageSecurityStandard = registerOutput<String>(
      'keyStorageSecurityStandard',
    );
    notAfter = registerOutput<String>('notAfter');
    notBefore = registerOutput<String>('notBefore');
    permanentDeletionTimeInDays = registerOutput<int?>(
      'permanentDeletionTimeInDays',
    );
    region = registerOutput<String>('region');
    revocationConfiguration =
        registerOutput<CertificateAuthorityRevocationConfiguration?>(
          'revocationConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            CertificateAuthorityRevocationConfiguration.fromMap,
          ),
        );
    serial = registerOutput<String>('serial');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    type = registerOutput<String?>('type');
    usageMode = registerOutput<String>('usageMode');
  }

  /// Creates a typed reference to an existing [CertificateAuthority] resource.
  CertificateAuthority.reference(String urn)
    : super(
        'aws:acmpca/certificateAuthority:CertificateAuthority',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    certificate = registerOutput<String>('certificate');
    certificateAuthorityConfiguration =
        registerOutput<CertificateAuthorityCertificateAuthorityConfiguration>(
          'certificateAuthorityConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            CertificateAuthorityCertificateAuthorityConfiguration.fromMap,
          ),
        );
    certificateChain = registerOutput<String>('certificateChain');
    certificateSigningRequest = registerOutput<String>(
      'certificateSigningRequest',
    );
    enabled = registerOutput<bool?>('enabled');
    keyStorageSecurityStandard = registerOutput<String>(
      'keyStorageSecurityStandard',
    );
    notAfter = registerOutput<String>('notAfter');
    notBefore = registerOutput<String>('notBefore');
    permanentDeletionTimeInDays = registerOutput<int?>(
      'permanentDeletionTimeInDays',
    );
    region = registerOutput<String>('region');
    revocationConfiguration =
        registerOutput<CertificateAuthorityRevocationConfiguration?>(
          'revocationConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            CertificateAuthorityRevocationConfiguration.fromMap,
          ),
        );
    serial = registerOutput<String>('serial');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    type = registerOutput<String?>('type');
    usageMode = registerOutput<String>('usageMode');
  }
}

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_catalog_encryption_settings_args.dart';
import 'data_catalog_encryption_settings_data_catalog_encryption_settings.dart';
import 'data_catalog_encryption_settings_state.dart';

/// Provides a Glue Data Catalog Encryption Settings resource.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.glue.DataCatalogEncryptionSettings("example", {dataCatalogEncryptionSettings: {
///     connectionPasswordEncryption: {
///         awsKmsKeyId: test.arn,
///         returnConnectionPasswordEncrypted: true,
///     },
///     encryptionAtRest: {
///         catalogEncryptionMode: "SSE-KMS",
///         catalogEncryptionServiceRole: testAwsIamRole.arn,
///         sseAwsKmsKeyId: test.arn,
///     },
/// }});
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.glue.DataCatalogEncryptionSettings("example", data_catalog_encryption_settings={
///     "connection_password_encryption": {
///         "aws_kms_key_id": test["arn"],
///         "return_connection_password_encrypted": True,
///     },
///     "encryption_at_rest": {
///         "catalog_encryption_mode": "SSE-KMS",
///         "catalog_encryption_service_role": test_aws_iam_role["arn"],
///         "sse_aws_kms_key_id": test["arn"],
///     },
/// })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Glue.DataCatalogEncryptionSettings("example", new()
///     {
///         DataCatalogEncryptionSettingsConfig = new Aws.Glue.Inputs.DataCatalogEncryptionSettingsDataCatalogEncryptionSettingsArgs
///         {
///             ConnectionPasswordEncryption = new Aws.Glue.Inputs.DataCatalogEncryptionSettingsDataCatalogEncryptionSettingsConnectionPasswordEncryptionArgs
///             {
///                 AwsKmsKeyId = test.Arn,
///                 ReturnConnectionPasswordEncrypted = true,
///             },
///             EncryptionAtRest = new Aws.Glue.Inputs.DataCatalogEncryptionSettingsDataCatalogEncryptionSettingsEncryptionAtRestArgs
///             {
///                 CatalogEncryptionMode = "SSE-KMS",
///                 CatalogEncryptionServiceRole = testAwsIamRole.Arn,
///                 SseAwsKmsKeyId = test.Arn,
///             },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/glue"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := glue.NewDataCatalogEncryptionSettings(ctx, "example", &glue.DataCatalogEncryptionSettingsArgs{
/// 			DataCatalogEncryptionSettings: &glue.DataCatalogEncryptionSettingsDataCatalogEncryptionSettingsArgs{
/// 				ConnectionPasswordEncryption: &glue.DataCatalogEncryptionSettingsDataCatalogEncryptionSettingsConnectionPasswordEncryptionArgs{
/// 					AwsKmsKeyId:                       pulumi.Any(test.Arn),
/// 					ReturnConnectionPasswordEncrypted: pulumi.Bool(true),
/// 				},
/// 				EncryptionAtRest: &glue.DataCatalogEncryptionSettingsDataCatalogEncryptionSettingsEncryptionAtRestArgs{
/// 					CatalogEncryptionMode:        pulumi.String("SSE-KMS"),
/// 					CatalogEncryptionServiceRole: pulumi.Any(testAwsIamRole.Arn),
/// 					SseAwsKmsKeyId:               pulumi.Any(test.Arn),
/// 				},
/// 			},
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
/// resource "aws_glue_data_catalog_encryption_settings" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   data_catalog_encryption_settings {
///     connection_password_encryption {
///       aws_kms_key_id                       = test.arn
///       return_connection_password_encrypted = true
///     }
///     encryption_at_rest {
///       catalog_encryption_mode         = "SSE-KMS"
///       catalog_encryption_service_role = testAwsIamRole.arn
///       sse_aws_kms_key_id              = test.arn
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
/// import com.pulumi.aws.glue.DataCatalogEncryptionSettings;
/// import com.pulumi.aws.glue.DataCatalogEncryptionSettingsArgs;
/// import com.pulumi.aws.glue.inputs.DataCatalogEncryptionSettingsDataCatalogEncryptionSettingsArgs;
/// import com.pulumi.aws.glue.inputs.DataCatalogEncryptionSettingsDataCatalogEncryptionSettingsConnectionPasswordEncryptionArgs;
/// import com.pulumi.aws.glue.inputs.DataCatalogEncryptionSettingsDataCatalogEncryptionSettingsEncryptionAtRestArgs;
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
///         var example = new DataCatalogEncryptionSettings("example", DataCatalogEncryptionSettingsArgs.builder()
///             .dataCatalogEncryptionSettings(DataCatalogEncryptionSettingsDataCatalogEncryptionSettingsArgs.builder()
///                 .connectionPasswordEncryption(DataCatalogEncryptionSettingsDataCatalogEncryptionSettingsConnectionPasswordEncryptionArgs.builder()
///                     .awsKmsKeyId(test.get("arn"))
///                     .returnConnectionPasswordEncrypted(true)
///                     .build())
///                 .encryptionAtRest(DataCatalogEncryptionSettingsDataCatalogEncryptionSettingsEncryptionAtRestArgs.builder()
///                     .catalogEncryptionMode("SSE-KMS")
///                     .catalogEncryptionServiceRole(testAwsIamRole.get("arn"))
///                     .sseAwsKmsKeyId(test.get("arn"))
///                     .build())
///                 .build())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:glue:DataCatalogEncryptionSettings
///     properties:
///       dataCatalogEncryptionSettings:
///         connectionPasswordEncryption:
///           awsKmsKeyId: ${test.arn}
///           returnConnectionPasswordEncrypted: true
///         encryptionAtRest:
///           catalogEncryptionMode: SSE-KMS
///           catalogEncryptionServiceRole: ${testAwsIamRole.arn}
///           sseAwsKmsKeyId: ${test.arn}
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import Glue Data Catalog Encryption Settings using `CATALOG-ID` (AWS account ID if not custom). For example:
///
/// ```sh
/// $ pulumi import aws:glue/dataCatalogEncryptionSettings:DataCatalogEncryptionSettings example 123456789012
/// ```
class DataCatalogEncryptionSettings extends pulumi.CustomResource {
  /// ID of the Data Catalog to set the security configuration for. If none is provided, the AWS account ID is used by default.
  late final pulumi.Output<String> catalogId;

  /// Security configuration to set. see `dataCatalogEncryptionSettings` Block.
  late final pulumi.Output<
    DataCatalogEncryptionSettingsDataCatalogEncryptionSettings
  >
  dataCatalogEncryptionSettings;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Creates a new [DataCatalogEncryptionSettings].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [DataCatalogEncryptionSettings]. {@macro pulumi_glue_data_catalog_encryption_settings_data_catalog_encryption_settings_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  DataCatalogEncryptionSettings(
    String name, {
    DataCatalogEncryptionSettingsArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:glue/dataCatalogEncryptionSettings:DataCatalogEncryptionSettings',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    catalogId = registerOutput<String>('catalogId');
    dataCatalogEncryptionSettings =
        registerOutput<
          DataCatalogEncryptionSettingsDataCatalogEncryptionSettings
        >(
          'dataCatalogEncryptionSettings',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            DataCatalogEncryptionSettingsDataCatalogEncryptionSettings.fromMap,
          ),
        );
    region = registerOutput<String>('region');
  }

  /// Gets an existing [DataCatalogEncryptionSettings] resource's state with the given [name] and [id].
  static DataCatalogEncryptionSettings get(
    String name,
    pulumi.Input<String> id, {
    DataCatalogEncryptionSettingsState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return DataCatalogEncryptionSettings._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  DataCatalogEncryptionSettings._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:glue/dataCatalogEncryptionSettings:DataCatalogEncryptionSettings',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    catalogId = registerOutput<String>('catalogId');
    dataCatalogEncryptionSettings =
        registerOutput<
          DataCatalogEncryptionSettingsDataCatalogEncryptionSettings
        >(
          'dataCatalogEncryptionSettings',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            DataCatalogEncryptionSettingsDataCatalogEncryptionSettings.fromMap,
          ),
        );
    region = registerOutput<String>('region');
  }

  /// Creates a typed reference to an existing [DataCatalogEncryptionSettings] resource.
  DataCatalogEncryptionSettings.reference(String urn)
    : super(
        'aws:glue/dataCatalogEncryptionSettings:DataCatalogEncryptionSettings',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    catalogId = registerOutput<String>('catalogId');
    dataCatalogEncryptionSettings =
        registerOutput<
          DataCatalogEncryptionSettingsDataCatalogEncryptionSettings
        >(
          'dataCatalogEncryptionSettings',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            DataCatalogEncryptionSettingsDataCatalogEncryptionSettings.fromMap,
          ),
        );
    region = registerOutput<String>('region');
  }
}

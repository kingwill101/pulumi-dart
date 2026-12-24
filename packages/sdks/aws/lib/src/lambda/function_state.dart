// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_accelerator_config.dart';
import 'function_capacity_provider_config.dart';
import 'function_dead_letter_config.dart';
import 'function_durable_config.dart';
import 'function_environment.dart';
import 'function_ephemeral_storage.dart';
import 'function_file_system_config.dart';
import 'function_image_config.dart';
import 'function_logging_config.dart';
import 'function_snap_start.dart';
import 'function_tenancy_config.dart';
import 'function_tracing_config.dart';
import 'function_vpc_config.dart';

/// Input properties used for looking up and filtering Function resources.
class const FunctionState({
  /// Configuration block for accelerator (GPU) resource requirements. Requires a `capacityProviderConfig` that points to an accelerator (GPU) Capacity Provider. Adding or removing `acceleratorConfig` forces a new function; modifying `acceleratorMemorySize` on an existing function is updated in place. See below.
  final pulumi.Input<FunctionAcceleratorConfig?>? acceleratorConfig,

  /// Instruction set architecture for your Lambda function. Valid values are `["x8664"]` and `["arm64"]`. Default is `["x8664"]`. Removing this attribute, function's architecture stays the same.
  final pulumi.Input<List<String>?>? architectures,

  /// ARN identifying your Lambda Function.
  final pulumi.Input<String?>? arn,

  /// Configuration block for Lambda Capacity Provider. See below.
  final pulumi.Input<FunctionCapacityProviderConfig?>? capacityProviderConfig,

  /// Path to the function's deployment package within the local filesystem. Conflicts with `imageUri` and `s3Bucket`. One of `filename`, `imageUri`, or `s3Bucket` must be specified.
  final pulumi.Input<dynamic>? code,

  /// Base64-encoded representation the source code package file. Use this argument to trigger updates when the function source code changes. For OCI, this value is relayed directly from the image digest. For zip files, this value is the Base64 encoded SHA-256 hash of the `.zip` file. Layers are not included in the calculation. To trigger updates using a non-standard hashing algorithm, use the `sourceCodeHash` argument instead.
  final pulumi.Input<String?>? codeSha256,

  /// ARN of a code-signing configuration to enable code signing for this function.
  final pulumi.Input<String?>? codeSigningConfigArn,

  /// Configuration block for dead letter queue. See below.
  final pulumi.Input<FunctionDeadLetterConfig?>? deadLetterConfig,

  /// Description of what your Lambda Function does.
  final pulumi.Input<String?>? description,

  /// Configuration block for durable function settings. See below. `durableConfig` may only be available in [limited regions](https://builder.aws.com/build/capabilities), including `us-east-2`.
  final pulumi.Input<FunctionDurableConfig?>? durableConfig,

  /// Configuration block for environment variables. See below.
  final pulumi.Input<FunctionEnvironment?>? environment,

  /// Amount of ephemeral storage (`/tmp`) to allocate for the Lambda Function. See below.
  final pulumi.Input<FunctionEphemeralStorage?>? ephemeralStorage,

  /// Configuration block for EFS or S3 Files file system. See below.
  final pulumi.Input<FunctionFileSystemConfig?>? fileSystemConfig,

  /// Function entry point in your code. Required if `packageType` is `Zip`.
  final pulumi.Input<String?>? handler,

  /// Container image configuration values. See below.
  final pulumi.Input<FunctionImageConfig?>? imageConfig,

  /// ECR image URI containing the function's deployment package. Conflicts with `filename` and `s3Bucket`. One of `filename`, `imageUri`, or `s3Bucket` must be specified.
  final pulumi.Input<String?>? imageUri,

  /// ARN to be used for invoking Lambda Function from API Gateway - to be used in `aws.apigateway.Integration`'s `uri`.
  final pulumi.Input<String?>? invokeArn,

  /// ARN of the KMS key used to encrypt environment variables. If not configured, Lambda uses an AWS owned key or an AWS managed key.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Date this resource was last modified.
  final pulumi.Input<String?>? lastModified,

  /// List of Lambda Layer Version ARNs (maximum of 5) to attach to your Lambda Function.
  final pulumi.Input<List<String>?>? layers,

  /// Configuration block for advanced logging settings. See below.
  final pulumi.Input<FunctionLoggingConfig?>? loggingConfig,

  /// Amount of memory in MB your Lambda Function can use at runtime. Valid value between 128 MB to 32,768 MB (32 GB), in 1 MB increments. Defaults to 128.
  final pulumi.Input<int?>? memorySize,

  /// Unique name for your Lambda Function.
  final pulumi.Input<String?>? name,

  /// Lambda deployment package type. Valid values are `Zip` and `Image`. Defaults to `Zip`.
  final pulumi.Input<String?>? packageType,

  /// Whether to publish creation/change as new Lambda Function Version. Defaults to `false`.
  final pulumi.Input<bool?>? publish,

  /// Whether to publish to a alias or version number. Omit for regular version publishing. Option is `LATEST_PUBLISHED`.
  final pulumi.Input<String?>? publishTo,

  /// ARN identifying your Lambda Function Version (if versioning is enabled via `publish = true`).
  final pulumi.Input<String?>? qualifiedArn,

  /// Qualified ARN (ARN with lambda version number) to be used for invoking Lambda Function from API Gateway - to be used in `aws.apigateway.Integration`'s `uri`.
  final pulumi.Input<String?>? qualifiedInvokeArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether to replace the security groups on the function's VPC configuration prior to destruction. Default is `false`.
  final pulumi.Input<bool?>? replaceSecurityGroupsOnDestroy,

  /// List of security group IDs to assign to the function's VPC configuration prior to destruction. Required if `replaceSecurityGroupsOnDestroy` is `true`.
  final pulumi.Input<List<String>?>? replacementSecurityGroupIds,

  /// Amount of reserved concurrent executions for this lambda function. A value of `0` disables lambda from being triggered and `-1` removes any concurrency limitations. Defaults to Unreserved Concurrency Limits `-1`.
  final pulumi.Input<int?>? reservedConcurrentExecutions,

  /// ARN to be used for invoking Lambda Function from API Gateway with response streaming - to be used in `aws.apigateway.Integration`'s `uri`.
  final pulumi.Input<String?>? responseStreamingInvokeArn,

  /// ARN of the function's execution role. The role provides the function's identity and access to AWS services and resources.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? role,

  /// Identifier of the function's runtime. Required if `packageType` is `Zip`. See [Runtimes](https://docs.aws.amazon.com/lambda/latest/dg/API_CreateFunction.html#SSS-CreateFunction-request-Runtime) for valid values.
  final pulumi.Input<dynamic>? runtime,

  /// S3 bucket location containing the function's deployment package. Conflicts with `filename` and `imageUri`. One of `filename`, `imageUri`, or `s3Bucket` must be specified.
  final pulumi.Input<String?>? s3Bucket,

  /// S3 key of an object containing the function's deployment package. Required if `s3Bucket` is set.
  final pulumi.Input<String?>? s3Key,

  /// Object version containing the function's deployment package. Conflicts with `filename` and `imageUri`.
  final pulumi.Input<String?>? s3ObjectVersion,

  /// ARN of the signing job.
  final pulumi.Input<String?>? signingJobArn,

  /// ARN of the signing profile version.
  final pulumi.Input<String?>? signingProfileVersionArn,

  /// Whether to retain the old version of a previously deployed Lambda Layer. Default is `false`.
  final pulumi.Input<bool?>? skipDestroy,

  /// Configuration block for snap start settings. See below.
  final pulumi.Input<FunctionSnapStart?>? snapStart,

  /// User-defined hash of the source code package file. Use this argument to trigger updates when the local function source code changes. This is a synthetic argument tracked only by the AWS provider and does not need to match the hashing algorithm used by Lambda to compute the `CodeSha256` response value. Out-of-band changes to the source code _will not_ be captured by this argument. To include out-of-band source code changes as an update trigger, use the `codeSha256` argument instead.
  final pulumi.Input<String?>? sourceCodeHash,

  /// Size in bytes of the function .zip file.
  final pulumi.Input<int?>? sourceCodeSize,

  /// ARN of the KMS key used to encrypt the function's `.zip` deployment package. Conflicts with `imageUri`.
  final pulumi.Input<String?>? sourceKmsKeyArn,

  /// Key-value map of tags for the Lambda function. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration block for Tenancy. See below.
  final pulumi.Input<FunctionTenancyConfig?>? tenancyConfig,

  /// Amount of time your Lambda Function has to run in seconds. Defaults to 3. Valid between 1 and 5400. The maximum depends on the invocation type and form factor: up to 1800 (30 minutes) for Event Functions that run on demand, and up to 5400 (90 minutes) for asynchronous and event source mapping invocations on Lambda Managed Instances.
  final pulumi.Input<int?>? timeout,

  /// Configuration block for X-Ray tracing. See below.
  final pulumi.Input<FunctionTracingConfig?>? tracingConfig,

  /// Whether to apply resource level timeout values while retrying eventually consistent API operations. By default the provider uses a 10 minute timeout to allow for propagation in the Lambda service. When set to `true`, this default value is replaced with the configurable resource timeouts. Increased timeout values may be useful in highly active accounts, or regions where propagation delays are inconsistent.
  final pulumi.Input<bool?>? useResourceTimeoutForPropagation,

  /// Latest published version of your Lambda Function.
  final pulumi.Input<String?>? version,

  /// Configuration block for VPC. See below.
  final pulumi.Input<FunctionVpcConfig?>? vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionAcceleratorConfig,
            Map<String, dynamic>
          >(acceleratorConfig, (value) => value.toMap()),
      'architectures': ?architectures,
      'arn': ?arn,
      'capacityProviderConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionCapacityProviderConfig,
            Map<String, dynamic>
          >(capacityProviderConfig, (value) => value.toMap()),
      'code': ?code,
      'codeSha256': ?codeSha256,
      'codeSigningConfigArn': ?codeSigningConfigArn,
      'deadLetterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionDeadLetterConfig,
            Map<String, dynamic>
          >(deadLetterConfig, (value) => value.toMap()),
      'description': ?description,
      'durableConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionDurableConfig,
            Map<String, dynamic>
          >(durableConfig, (value) => value.toMap()),
      'environment':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionEnvironment,
            Map<String, dynamic>
          >(environment, (value) => value.toMap()),
      'ephemeralStorage':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionEphemeralStorage,
            Map<String, dynamic>
          >(ephemeralStorage, (value) => value.toMap()),
      'fileSystemConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionFileSystemConfig,
            Map<String, dynamic>
          >(fileSystemConfig, (value) => value.toMap()),
      'handler': ?handler,
      'imageConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionImageConfig,
            Map<String, dynamic>
          >(imageConfig, (value) => value.toMap()),
      'imageUri': ?imageUri,
      'invokeArn': ?invokeArn,
      'kmsKeyArn': ?kmsKeyArn,
      'lastModified': ?lastModified,
      'layers': ?layers,
      'loggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionLoggingConfig,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
      'memorySize': ?memorySize,
      'name': ?name,
      'packageType': ?packageType,
      'publish': ?publish,
      'publishTo': ?publishTo,
      'qualifiedArn': ?qualifiedArn,
      'qualifiedInvokeArn': ?qualifiedInvokeArn,
      'region': ?region,
      'replaceSecurityGroupsOnDestroy': ?replaceSecurityGroupsOnDestroy,
      'replacementSecurityGroupIds': ?replacementSecurityGroupIds,
      'reservedConcurrentExecutions': ?reservedConcurrentExecutions,
      'responseStreamingInvokeArn': ?responseStreamingInvokeArn,
      'role': ?role,
      'runtime': ?runtime,
      's3Bucket': ?s3Bucket,
      's3Key': ?s3Key,
      's3ObjectVersion': ?s3ObjectVersion,
      'signingJobArn': ?signingJobArn,
      'signingProfileVersionArn': ?signingProfileVersionArn,
      'skipDestroy': ?skipDestroy,
      'snapStart':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionSnapStart,
            Map<String, dynamic>
          >(snapStart, (value) => value.toMap()),
      'sourceCodeHash': ?sourceCodeHash,
      'sourceCodeSize': ?sourceCodeSize,
      'sourceKmsKeyArn': ?sourceKmsKeyArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'tenancyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionTenancyConfig,
            Map<String, dynamic>
          >(tenancyConfig, (value) => value.toMap()),
      'timeout': ?timeout,
      'tracingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionTracingConfig,
            Map<String, dynamic>
          >(tracingConfig, (value) => value.toMap()),
      'useResourceTimeoutForPropagation': ?useResourceTimeoutForPropagation,
      'version': ?version,
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorConfig: pulumi.decodeOptionalObjectInput(
        map['acceleratorConfig'],
        FunctionAcceleratorConfig.fromMap,
      ),
      architectures: pulumi.decodeOptionalInput(
        map['architectures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      capacityProviderConfig: pulumi.decodeOptionalObjectInput(
        map['capacityProviderConfig'],
        FunctionCapacityProviderConfig.fromMap,
      ),
      code: pulumi.decodeOptionalInput(map['code'], (value) => value),
      codeSha256: pulumi.decodeOptionalInput(
        map['codeSha256'],
        pulumi.decodeString,
      ),
      codeSigningConfigArn: pulumi.decodeOptionalInput(
        map['codeSigningConfigArn'],
        pulumi.decodeString,
      ),
      deadLetterConfig: pulumi.decodeOptionalObjectInput(
        map['deadLetterConfig'],
        FunctionDeadLetterConfig.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      durableConfig: pulumi.decodeOptionalObjectInput(
        map['durableConfig'],
        FunctionDurableConfig.fromMap,
      ),
      environment: pulumi.decodeOptionalObjectInput(
        map['environment'],
        FunctionEnvironment.fromMap,
      ),
      ephemeralStorage: pulumi.decodeOptionalObjectInput(
        map['ephemeralStorage'],
        FunctionEphemeralStorage.fromMap,
      ),
      fileSystemConfig: pulumi.decodeOptionalObjectInput(
        map['fileSystemConfig'],
        FunctionFileSystemConfig.fromMap,
      ),
      handler: pulumi.decodeOptionalInput(map['handler'], pulumi.decodeString),
      imageConfig: pulumi.decodeOptionalObjectInput(
        map['imageConfig'],
        FunctionImageConfig.fromMap,
      ),
      imageUri: pulumi.decodeOptionalInput(
        map['imageUri'],
        pulumi.decodeString,
      ),
      invokeArn: pulumi.decodeOptionalInput(
        map['invokeArn'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      lastModified: pulumi.decodeOptionalInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      layers: pulumi.decodeOptionalInput(
        map['layers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loggingConfig: pulumi.decodeOptionalObjectInput(
        map['loggingConfig'],
        FunctionLoggingConfig.fromMap,
      ),
      memorySize: pulumi.decodeOptionalInput(
        map['memorySize'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      packageType: pulumi.decodeOptionalInput(
        map['packageType'],
        pulumi.decodeString,
      ),
      publish: pulumi.decodeOptionalInput(map['publish'], pulumi.decodeBool),
      publishTo: pulumi.decodeOptionalInput(
        map['publishTo'],
        pulumi.decodeString,
      ),
      qualifiedArn: pulumi.decodeOptionalInput(
        map['qualifiedArn'],
        pulumi.decodeString,
      ),
      qualifiedInvokeArn: pulumi.decodeOptionalInput(
        map['qualifiedInvokeArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replaceSecurityGroupsOnDestroy: pulumi.decodeOptionalInput(
        map['replaceSecurityGroupsOnDestroy'],
        pulumi.decodeBool,
      ),
      replacementSecurityGroupIds: pulumi.decodeOptionalInput(
        map['replacementSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      reservedConcurrentExecutions: pulumi.decodeOptionalInput(
        map['reservedConcurrentExecutions'],
        pulumi.decodeInt,
      ),
      responseStreamingInvokeArn: pulumi.decodeOptionalInput(
        map['responseStreamingInvokeArn'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      runtime: pulumi.decodeOptionalInput(map['runtime'], (value) => value),
      s3Bucket: pulumi.decodeOptionalInput(
        map['s3Bucket'],
        pulumi.decodeString,
      ),
      s3Key: pulumi.decodeOptionalInput(map['s3Key'], pulumi.decodeString),
      s3ObjectVersion: pulumi.decodeOptionalInput(
        map['s3ObjectVersion'],
        pulumi.decodeString,
      ),
      signingJobArn: pulumi.decodeOptionalInput(
        map['signingJobArn'],
        pulumi.decodeString,
      ),
      signingProfileVersionArn: pulumi.decodeOptionalInput(
        map['signingProfileVersionArn'],
        pulumi.decodeString,
      ),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
      snapStart: pulumi.decodeOptionalObjectInput(
        map['snapStart'],
        FunctionSnapStart.fromMap,
      ),
      sourceCodeHash: pulumi.decodeOptionalInput(
        map['sourceCodeHash'],
        pulumi.decodeString,
      ),
      sourceCodeSize: pulumi.decodeOptionalInput(
        map['sourceCodeSize'],
        pulumi.decodeInt,
      ),
      sourceKmsKeyArn: pulumi.decodeOptionalInput(
        map['sourceKmsKeyArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenancyConfig: pulumi.decodeOptionalObjectInput(
        map['tenancyConfig'],
        FunctionTenancyConfig.fromMap,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      tracingConfig: pulumi.decodeOptionalObjectInput(
        map['tracingConfig'],
        FunctionTracingConfig.fromMap,
      ),
      useResourceTimeoutForPropagation: pulumi.decodeOptionalInput(
        map['useResourceTimeoutForPropagation'],
        pulumi.decodeBool,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        FunctionVpcConfig.fromMap,
      ),
    );
  }
}

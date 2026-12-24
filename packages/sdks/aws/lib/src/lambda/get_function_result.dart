// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_function_accelerator_config.dart';
import 'get_function_capacity_provider_config.dart';
import 'get_function_dead_letter_config.dart';
import 'get_function_durable_config.dart';
import 'get_function_environment.dart';
import 'get_function_ephemeral_storage.dart';
import 'get_function_file_system_config.dart';
import 'get_function_logging_config.dart';
import 'get_function_tenancy_config.dart';
import 'get_function_tracing_config.dart';
import 'get_function_vpc_config.dart';

/// Result data returned by getFunction.
class const GetFunctionResult({
  /// Accelerator (GPU) resource requirements for the Lambda function. See `acceleratorConfig` below.
  final List<GetFunctionAcceleratorConfig>? acceleratorConfigs,

  /// Instruction set architecture for the Lambda function.
  final List<String>? architectures,

  /// ARN of the Amazon EFS Access Point that provides access to the file system.
  final String? arn,

  /// Configuration for Lambda function's capacity provider. See `capacityProviderConfig` below.
  final List<GetFunctionCapacityProviderConfig>? capacityProviderConfigs,

  /// Base64-encoded representation of raw SHA-256 sum of the zip file.
  final String? codeSha256,

  /// ARN for a Code Signing Configuration.
  final String? codeSigningConfigArn,

  /// Configuration for the function's dead letter queue. See `deadLetterConfig` below.
  final GetFunctionDeadLetterConfig? deadLetterConfig,

  /// Description of what your Lambda Function does.
  final String? description,

  /// Configuration for the function's durable settings. See `durableConfig` below.
  final List<GetFunctionDurableConfig>? durableConfigs,

  /// Lambda environment's configuration settings. See `environment` below.
  final GetFunctionEnvironment? environment,

  /// Amount of ephemeral storage (`/tmp`) allocated for the Lambda Function. See `ephemeralStorage` below.
  final List<GetFunctionEphemeralStorage>? ephemeralStorages,

  /// Connection settings for an Amazon EFS file system. See `fileSystemConfig` below.
  final List<GetFunctionFileSystemConfig>? fileSystemConfigs,
  final String? functionName,

  /// Function entrypoint in your code.
  final String? handler,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// URI of the container image.
  final String? imageUri,

  /// ARN to be used for invoking Lambda Function from API Gateway. **Note:** Starting with `v4.51.0` of the provider, this will not include the qualifier.
  final String? invokeArn,

  /// ARN of the KMS key used to encrypt the durable function's execution state.
  final String? kmsKeyArn,

  /// Date this resource was last modified.
  final String? lastModified,

  /// List of Lambda Layer ARNs attached to your Lambda Function.
  final List<String>? layers,

  /// Advanced logging settings. See `loggingConfig` below.
  final List<GetFunctionLoggingConfig>? loggingConfigs,

  /// Amount of memory in MB your Lambda Function can use at runtime.
  final int? memorySize,

  /// Qualified (`:QUALIFIER` or `:VERSION` suffix) ARN identifying your Lambda Function. See also `arn`.
  final String? qualifiedArn,

  /// Qualified (`:QUALIFIER` or `:VERSION` suffix) ARN to be used for invoking Lambda Function from API Gateway. See also `invokeArn`.
  final String? qualifiedInvokeArn,
  final String? qualifier,
  final String? region,

  /// Amount of reserved concurrent executions for this Lambda function or `-1` if unreserved.
  final int? reservedConcurrentExecutions,

  /// ARN to be used for invoking Lambda Function from API Gateway with response streaming.
  final String? responseStreamingInvokeArn,

  /// IAM role attached to the Lambda Function.
  final String? role,

  /// Runtime environment for the Lambda function.
  final String? runtime,

  /// ARN of a signing job.
  final String? signingJobArn,

  /// ARN for a signing profile version.
  final String? signingProfileVersionArn,

  /// (**Deprecated** use `codeSha256` instead) Base64-encoded representation of raw SHA-256 sum of the zip file.
  final String? sourceCodeHash,

  /// Size in bytes of the function .zip file.
  final int? sourceCodeSize,

  /// ARN of the KMS key used to encrypt the function's `.zip` deployment package.
  final String? sourceKmsKeyArn,

  /// Map of tags assigned to the Lambda Function.
  final Map<String, String>? tags,

  /// Tenancy settings of the function. See `tenancyConfig` below.
  final List<GetFunctionTenancyConfig>? tenancyConfigs,

  /// Function execution time at which Lambda should terminate the function.
  final int? timeout,

  /// Tracing settings of the function. See `tracingConfig` below.
  final GetFunctionTracingConfig? tracingConfig,

  /// Version of the Lambda function returned. If `qualifier` is not set, this will resolve to the most recent published version. If no published version of the function exists, `version` will resolve to `$LATEST`.
  final String? version,

  /// VPC configuration associated with your Lambda function. See `vpcConfig` below.
  final GetFunctionVpcConfig? vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorConfigs': ?switch (acceleratorConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionAcceleratorConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'architectures': ?architectures,
      'arn': ?arn,
      'capacityProviderConfigs': ?switch (capacityProviderConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionCapacityProviderConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'codeSha256': ?codeSha256,
      'codeSigningConfigArn': ?codeSigningConfigArn,
      'deadLetterConfig': ?deadLetterConfig?.toMap(),
      'description': ?description,
      'durableConfigs': ?switch (durableConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionDurableConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'environment': ?environment?.toMap(),
      'ephemeralStorages': ?switch (ephemeralStorages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionEphemeralStorage,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'fileSystemConfigs': ?switch (fileSystemConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionFileSystemConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'functionName': ?functionName,
      'handler': ?handler,
      'id': ?id,
      'imageUri': ?imageUri,
      'invokeArn': ?invokeArn,
      'kmsKeyArn': ?kmsKeyArn,
      'lastModified': ?lastModified,
      'layers': ?layers,
      'loggingConfigs': ?switch (loggingConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionLoggingConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'memorySize': ?memorySize,
      'qualifiedArn': ?qualifiedArn,
      'qualifiedInvokeArn': ?qualifiedInvokeArn,
      'qualifier': ?qualifier,
      'region': ?region,
      'reservedConcurrentExecutions': ?reservedConcurrentExecutions,
      'responseStreamingInvokeArn': ?responseStreamingInvokeArn,
      'role': ?role,
      'runtime': ?runtime,
      'signingJobArn': ?signingJobArn,
      'signingProfileVersionArn': ?signingProfileVersionArn,
      'sourceCodeHash': ?sourceCodeHash,
      'sourceCodeSize': ?sourceCodeSize,
      'sourceKmsKeyArn': ?sourceKmsKeyArn,
      'tags': ?tags,
      'tenancyConfigs': ?switch (tenancyConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionTenancyConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'timeout': ?timeout,
      'tracingConfig': ?tracingConfig?.toMap(),
      'version': ?version,
      'vpcConfig': ?vpcConfig?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorConfigs: pulumi.decodeOptional(
        map['acceleratorConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionAcceleratorConfig.fromMap,
        ),
      ),
      architectures: pulumi.decodeOptional(
        map['architectures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      capacityProviderConfigs: pulumi.decodeOptional(
        map['capacityProviderConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionCapacityProviderConfig.fromMap,
        ),
      ),
      codeSha256: pulumi.decodeOptional(map['codeSha256'], pulumi.decodeString),
      codeSigningConfigArn: pulumi.decodeOptional(
        map['codeSigningConfigArn'],
        pulumi.decodeString,
      ),
      deadLetterConfig: pulumi.decodeNullableObject(
        map['deadLetterConfig'],
        GetFunctionDeadLetterConfig.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      durableConfigs: pulumi.decodeOptional(
        map['durableConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetFunctionDurableConfig.fromMap),
      ),
      environment: pulumi.decodeNullableObject(
        map['environment'],
        GetFunctionEnvironment.fromMap,
      ),
      ephemeralStorages: pulumi.decodeOptional(
        map['ephemeralStorages'],
        (value) =>
            pulumi.decodeObjectList(value, GetFunctionEphemeralStorage.fromMap),
      ),
      fileSystemConfigs: pulumi.decodeOptional(
        map['fileSystemConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetFunctionFileSystemConfig.fromMap),
      ),
      functionName: pulumi.decodeOptional(
        map['functionName'],
        pulumi.decodeString,
      ),
      handler: pulumi.decodeOptional(map['handler'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageUri: pulumi.decodeOptional(map['imageUri'], pulumi.decodeString),
      invokeArn: pulumi.decodeOptional(map['invokeArn'], pulumi.decodeString),
      kmsKeyArn: pulumi.decodeOptional(map['kmsKeyArn'], pulumi.decodeString),
      lastModified: pulumi.decodeOptional(
        map['lastModified'],
        pulumi.decodeString,
      ),
      layers: pulumi.decodeOptional(
        map['layers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loggingConfigs: pulumi.decodeOptional(
        map['loggingConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetFunctionLoggingConfig.fromMap),
      ),
      memorySize: pulumi.decodeOptional(map['memorySize'], pulumi.decodeInt),
      qualifiedArn: pulumi.decodeOptional(
        map['qualifiedArn'],
        pulumi.decodeString,
      ),
      qualifiedInvokeArn: pulumi.decodeOptional(
        map['qualifiedInvokeArn'],
        pulumi.decodeString,
      ),
      qualifier: pulumi.decodeOptional(map['qualifier'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      reservedConcurrentExecutions: pulumi.decodeOptional(
        map['reservedConcurrentExecutions'],
        pulumi.decodeInt,
      ),
      responseStreamingInvokeArn: pulumi.decodeOptional(
        map['responseStreamingInvokeArn'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptional(map['role'], pulumi.decodeString),
      runtime: pulumi.decodeOptional(map['runtime'], pulumi.decodeString),
      signingJobArn: pulumi.decodeOptional(
        map['signingJobArn'],
        pulumi.decodeString,
      ),
      signingProfileVersionArn: pulumi.decodeOptional(
        map['signingProfileVersionArn'],
        pulumi.decodeString,
      ),
      sourceCodeHash: pulumi.decodeOptional(
        map['sourceCodeHash'],
        pulumi.decodeString,
      ),
      sourceCodeSize: pulumi.decodeOptional(
        map['sourceCodeSize'],
        pulumi.decodeInt,
      ),
      sourceKmsKeyArn: pulumi.decodeOptional(
        map['sourceKmsKeyArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenancyConfigs: pulumi.decodeOptional(
        map['tenancyConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetFunctionTenancyConfig.fromMap),
      ),
      timeout: pulumi.decodeOptional(map['timeout'], pulumi.decodeInt),
      tracingConfig: pulumi.decodeNullableObject(
        map['tracingConfig'],
        GetFunctionTracingConfig.fromMap,
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      vpcConfig: pulumi.decodeNullableObject(
        map['vpcConfig'],
        GetFunctionVpcConfig.fromMap,
      ),
    );
  }
}

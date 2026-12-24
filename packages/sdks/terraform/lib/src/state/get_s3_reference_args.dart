// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_state_get_s3_reference_args_doc}
/// Arguments for getS3Reference.
/// {@endtemplate}
/// {@macro pulumi_state_get_s3_reference_args_doc}
class GetS3ReferenceArgs {
  /// AWS access key.
  final pulumi.Input<String?>? accessKey;

  /// The duration, in seconds, of the assume role session.
  final pulumi.Input<int?>? assumeRoleDurationSeconds;

  /// IAM Policy JSON describing further restricting permissions for the IAM Role being assumed.
  final pulumi.Input<String?>? assumeRolePolicy;

  /// Amazon Resource Names (ARNs) of IAM Policies describing further restricting permissions for the IAM Role being assumed.
  final pulumi.Input<List<String>?>? assumeRolePolicyArns;

  /// Assume role session tags.
  final pulumi.Input<Map<String, String>?>? assumeRoleTags;

  /// Assume role session tag keys to pass to any subsequent sessions.
  final pulumi.Input<List<String>?>? assumeRoleTransitiveTagKeys;

  /// The name of the S3 bucket.
  final pulumi.Input<String> bucket;

  /// Whether to enable server side encryption of the state file.
  final pulumi.Input<bool?>? encrypt;

  /// A custom endpoint for the S3 API.
  final pulumi.Input<String?>? endpoint;

  /// The external ID to use when assuming the role.
  final pulumi.Input<String?>? externalId;

  /// Force s3 to use path-style addressing instead of virtual hosted-bucket addressing. Required by most S3-compatible stores.
  final pulumi.Input<bool?>? forcePathStyle;

  /// A custom endpoint for the IAM API.
  final pulumi.Input<String?>? iamEndpoint;

  /// The path to the state file inside the bucket. When using a non-default workspace, the state path is /workspace_key_prefix/workspace_name/key.
  final pulumi.Input<String> key;

  /// The ARN of a KMS Key to use for encrypting the state.
  final pulumi.Input<String?>? kmsKeyId;

  /// The maximum number of times an AWS API request is retried on retryable failure.
  final pulumi.Input<int?>? maxRetries;

  /// AWS profile name as set in the shared credentials file.
  final pulumi.Input<String?>? profile;

  /// AWS region of the S3 bucket. Falls back to the AWS_REGION or AWS_DEFAULT_REGION environment variables when unset.
  final pulumi.Input<String?>? region;

  /// The ARN of an IAM Role to be assumed in order to read the state.
  final pulumi.Input<String?>? roleArn;

  /// AWS secret key.
  final pulumi.Input<String?>? secretKey;

  /// The session name to use when assuming the role.
  final pulumi.Input<String?>? sessionName;

  /// Path to a shared credentials file.
  final pulumi.Input<String?>? sharedCredentialsFile;

  /// Skip the credentials validation via the STS API.
  final pulumi.Input<bool?>? skipCredentialsValidation;

  /// Skip the AWS Metadata API check.
  final pulumi.Input<bool?>? skipMetadataApiCheck;

  /// Skip static validation of region name.
  final pulumi.Input<bool?>? skipRegionValidation;

  /// The base64-encoded encryption key to use for server-side encryption with customer-provided keys (SSE-C).
  final pulumi.Input<String?>? sseCustomerKey;

  /// A custom endpoint for the STS API.
  final pulumi.Input<String?>? stsEndpoint;

  /// AWS session token.
  final pulumi.Input<String?>? token;

  /// The Terraform workspace to read state from.
  final pulumi.Input<String?>? workspace;

  /// The prefix applied to the non-default state path inside the bucket.
  final pulumi.Input<String?>? workspaceKeyPrefix;

  /// Creates a new [GetS3ReferenceArgs].
  /// [accessKey] AWS access key.
  /// [assumeRoleDurationSeconds] The duration, in seconds, of the assume role session.
  /// [assumeRolePolicy] IAM Policy JSON describing further restricting permissions for the IAM Role being assumed.
  /// [assumeRolePolicyArns] Amazon Resource Names (ARNs) of IAM Policies describing further restricting permissions for the IAM Role being assumed.
  /// [assumeRoleTags] Assume role session tags.
  /// [assumeRoleTransitiveTagKeys] Assume role session tag keys to pass to any subsequent sessions.
  /// [bucket] The name of the S3 bucket.
  /// [encrypt] Whether to enable server side encryption of the state file.
  /// [endpoint] A custom endpoint for the S3 API.
  /// [externalId] The external ID to use when assuming the role.
  /// [forcePathStyle] Force s3 to use path-style addressing instead of virtual hosted-bucket addressing. Required by most S3-compatible stores.
  /// [iamEndpoint] A custom endpoint for the IAM API.
  /// [key] The path to the state file inside the bucket. When using a non-default workspace, the state path is /workspace_key_prefix/workspace_name/key.
  /// [kmsKeyId] The ARN of a KMS Key to use for encrypting the state.
  /// [maxRetries] The maximum number of times an AWS API request is retried on retryable failure.
  /// [profile] AWS profile name as set in the shared credentials file.
  /// [region] AWS region of the S3 bucket. Falls back to the AWS_REGION or AWS_DEFAULT_REGION environment variables when unset.
  /// [roleArn] The ARN of an IAM Role to be assumed in order to read the state.
  /// [secretKey] AWS secret key.
  /// [sessionName] The session name to use when assuming the role.
  /// [sharedCredentialsFile] Path to a shared credentials file.
  /// [skipCredentialsValidation] Skip the credentials validation via the STS API.
  /// [skipMetadataApiCheck] Skip the AWS Metadata API check.
  /// [skipRegionValidation] Skip static validation of region name.
  /// [sseCustomerKey] The base64-encoded encryption key to use for server-side encryption with customer-provided keys (SSE-C).
  /// [stsEndpoint] A custom endpoint for the STS API.
  /// [token] AWS session token.
  /// [workspace] The Terraform workspace to read state from.
  /// [workspaceKeyPrefix] The prefix applied to the non-default state path inside the bucket.
  new({
    this.accessKey,
    this.assumeRoleDurationSeconds,
    this.assumeRolePolicy,
    this.assumeRolePolicyArns,
    this.assumeRoleTags,
    this.assumeRoleTransitiveTagKeys,
    required this.bucket,
    this.encrypt,
    this.endpoint,
    this.externalId,
    this.forcePathStyle,
    this.iamEndpoint,
    required this.key,
    this.kmsKeyId,
    this.maxRetries,
    this.profile,
    this.region,
    this.roleArn,
    this.secretKey,
    this.sessionName,
    this.sharedCredentialsFile,
    this.skipCredentialsValidation,
    this.skipMetadataApiCheck,
    this.skipRegionValidation,
    this.sseCustomerKey,
    this.stsEndpoint,
    this.token,
    pulumi.Input<String?>? workspace,
    this.workspaceKeyPrefix,
  }) : workspace = workspace ?? pulumi.Input.fromValue('default');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKey': ?accessKey,
      'assumeRoleDurationSeconds': ?assumeRoleDurationSeconds,
      'assumeRolePolicy': ?assumeRolePolicy,
      'assumeRolePolicyArns': ?assumeRolePolicyArns,
      'assumeRoleTags': ?assumeRoleTags,
      'assumeRoleTransitiveTagKeys': ?assumeRoleTransitiveTagKeys,
      'bucket': bucket,
      'encrypt': ?encrypt,
      'endpoint': ?endpoint,
      'externalId': ?externalId,
      'forcePathStyle': ?forcePathStyle,
      'iamEndpoint': ?iamEndpoint,
      'key': key,
      'kmsKeyId': ?kmsKeyId,
      'maxRetries': ?maxRetries,
      'profile': ?profile,
      'region': ?region,
      'roleArn': ?roleArn,
      'secretKey': ?secretKey,
      'sessionName': ?sessionName,
      'sharedCredentialsFile': ?sharedCredentialsFile,
      'skipCredentialsValidation': ?skipCredentialsValidation,
      'skipMetadataApiCheck': ?skipMetadataApiCheck,
      'skipRegionValidation': ?skipRegionValidation,
      'sseCustomerKey': ?sseCustomerKey,
      'stsEndpoint': ?stsEndpoint,
      'token': ?token,
      'workspace': ?workspace,
      'workspaceKeyPrefix': ?workspaceKeyPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKey: pulumi.decodeOptionalInput(
        map['accessKey'],
        pulumi.decodeString,
      ),
      assumeRoleDurationSeconds: pulumi.decodeOptionalInput(
        map['assumeRoleDurationSeconds'],
        pulumi.decodeInt,
      ),
      assumeRolePolicy: pulumi.decodeOptionalInput(
        map['assumeRolePolicy'],
        pulumi.decodeString,
      ),
      assumeRolePolicyArns: pulumi.decodeOptionalInput(
        map['assumeRolePolicyArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      assumeRoleTags: pulumi.decodeOptionalInput(
        map['assumeRoleTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      assumeRoleTransitiveTagKeys: pulumi.decodeOptionalInput(
        map['assumeRoleTransitiveTagKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      encrypt: pulumi.decodeOptionalInput(map['encrypt'], pulumi.decodeBool),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      forcePathStyle: pulumi.decodeOptionalInput(
        map['forcePathStyle'],
        pulumi.decodeBool,
      ),
      iamEndpoint: pulumi.decodeOptionalInput(
        map['iamEndpoint'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      maxRetries: pulumi.decodeOptionalInput(
        map['maxRetries'],
        pulumi.decodeInt,
      ),
      profile: pulumi.decodeOptionalInput(map['profile'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      secretKey: pulumi.decodeOptionalInput(
        map['secretKey'],
        pulumi.decodeString,
      ),
      sessionName: pulumi.decodeOptionalInput(
        map['sessionName'],
        pulumi.decodeString,
      ),
      sharedCredentialsFile: pulumi.decodeOptionalInput(
        map['sharedCredentialsFile'],
        pulumi.decodeString,
      ),
      skipCredentialsValidation: pulumi.decodeOptionalInput(
        map['skipCredentialsValidation'],
        pulumi.decodeBool,
      ),
      skipMetadataApiCheck: pulumi.decodeOptionalInput(
        map['skipMetadataApiCheck'],
        pulumi.decodeBool,
      ),
      skipRegionValidation: pulumi.decodeOptionalInput(
        map['skipRegionValidation'],
        pulumi.decodeBool,
      ),
      sseCustomerKey: pulumi.decodeOptionalInput(
        map['sseCustomerKey'],
        pulumi.decodeString,
      ),
      stsEndpoint: pulumi.decodeOptionalInput(
        map['stsEndpoint'],
        pulumi.decodeString,
      ),
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
      workspace: pulumi.decodeOptionalInput(
        map['workspace'],
        pulumi.decodeString,
      ),
      workspaceKeyPrefix: pulumi.decodeOptionalInput(
        map['workspaceKeyPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}

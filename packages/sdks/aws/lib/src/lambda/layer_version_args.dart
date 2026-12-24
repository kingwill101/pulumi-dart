// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lambda_layer_version_layer_version_args_doc}
/// The set of arguments for LayerVersion.
/// {@endtemplate}
/// {@macro pulumi_lambda_layer_version_layer_version_args_doc}
class const LayerVersionArgs({
  /// Path to the function's deployment package within the local filesystem. If defined, The `s3_`-prefixed options cannot be used.
  final pulumi.Input<dynamic>? code,

  /// List of [Architectures](https://docs.aws.amazon.com/lambda/latest/dg/API_PublishLayerVersion.html#SSS-PublishLayerVersion-request-CompatibleArchitectures) this layer is compatible with. Currently `x8664` and `arm64` can be specified.
  final pulumi.Input<List<String>?>? compatibleArchitectures,

  /// List of [Runtimes](https://docs.aws.amazon.com/lambda/latest/dg/API_PublishLayerVersion.html#SSS-PublishLayerVersion-request-CompatibleRuntimes) this layer is compatible with. Up to 15 runtimes can be specified.
  final pulumi.Input<List<String>?>? compatibleRuntimes,

  /// Description of what your Lambda Layer does.
  final pulumi.Input<String?>? description,

  /// Unique name for your Lambda Layer.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> layerName,

  /// License info for your Lambda Layer. See [License Info](https://docs.aws.amazon.com/lambda/latest/dg/API_PublishLayerVersion.html#SSS-PublishLayerVersion-request-LicenseInfo).
  final pulumi.Input<String?>? licenseInfo,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// S3 bucket location containing the function's deployment package. Conflicts with `filename`. This bucket must reside in the same AWS region where you are creating the Lambda function.
  final pulumi.Input<String?>? s3Bucket,

  /// S3 key of an object containing the function's deployment package. Conflicts with `filename`.
  final pulumi.Input<String?>? s3Key,

  /// Object version containing the function's deployment package. Conflicts with `filename`.
  final pulumi.Input<String?>? s3ObjectVersion,

  /// Whether to retain the old version of a previously deployed Lambda Layer. Default is `false`. When this is not set to `true`, changing any of `compatibleArchitectures`, `compatibleRuntimes`, `description`, `filename`, `layerName`, `licenseInfo`, `s3Bucket`, `s3Key`, `s3ObjectVersion`, or `sourceCodeHash` forces deletion of the existing layer version and creation of a new layer version.
  final pulumi.Input<bool?>? skipDestroy,

  /// Virtual attribute used to trigger replacement when source code changes. Must be set to a base64-encoded SHA256 hash of the package file specified with either `filename` or `s3Key`. The usual way to set this is `filebase64sha256("file.zip")` or `base64sha256(file("file.zip"))`, where "file.zip" is the local filename of the lambda layer source archive.
  final pulumi.Input<String?>? sourceCodeHash,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'compatibleArchitectures': ?compatibleArchitectures,
      'compatibleRuntimes': ?compatibleRuntimes,
      'description': ?description,
      'layerName': layerName,
      'licenseInfo': ?licenseInfo,
      'region': ?region,
      's3Bucket': ?s3Bucket,
      's3Key': ?s3Key,
      's3ObjectVersion': ?s3ObjectVersion,
      'skipDestroy': ?skipDestroy,
      'sourceCodeHash': ?sourceCodeHash,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], (value) => value),
      compatibleArchitectures: pulumi.decodeOptionalInput(
        map['compatibleArchitectures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      compatibleRuntimes: pulumi.decodeOptionalInput(
        map['compatibleRuntimes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      layerName: pulumi.decodeInput(map['layerName'], pulumi.decodeString),
      licenseInfo: pulumi.decodeOptionalInput(
        map['licenseInfo'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3Bucket: pulumi.decodeOptionalInput(
        map['s3Bucket'],
        pulumi.decodeString,
      ),
      s3Key: pulumi.decodeOptionalInput(map['s3Key'], pulumi.decodeString),
      s3ObjectVersion: pulumi.decodeOptionalInput(
        map['s3ObjectVersion'],
        pulumi.decodeString,
      ),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
      sourceCodeHash: pulumi.decodeOptionalInput(
        map['sourceCodeHash'],
        pulumi.decodeString,
      ),
    );
  }
}

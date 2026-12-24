// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLayerVersion.
class const GetLayerVersionResult({
  /// ARN of the Lambda Layer with version.
  final String? arn,

  /// Base64-encoded representation of raw SHA-256 sum of the zip file.
  final String? codeSha256,
  final String? compatibleArchitecture,

  /// List of [Architectures](https://docs.aws.amazon.com/lambda/latest/dg/API_GetLayerVersion.html#SSS-GetLayerVersion-response-CompatibleArchitectures) the specific Lambda Layer version is compatible with.
  final List<String>? compatibleArchitectures,
  final String? compatibleRuntime,

  /// List of [Runtimes](https://docs.aws.amazon.com/lambda/latest/dg/API_GetLayerVersion.html#SSS-GetLayerVersion-response-CompatibleRuntimes) the specific Lambda Layer version is compatible with.
  final List<String>? compatibleRuntimes,

  /// Date this resource was created.
  final String? createdDate,

  /// Description of the specific Lambda Layer version.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ARN of the Lambda Layer without version.
  final String? layerArn,
  final String? layerName,
  final String? layerVersionArn,

  /// License info associated with the specific Lambda Layer version.
  final String? licenseInfo,
  final String? region,

  /// ARN of a signing job.
  final String? signingJobArn,

  /// ARN for a signing profile version.
  final String? signingProfileVersionArn,

  /// (**Deprecated** use `codeSha256` instead) Base64-encoded representation of raw SHA-256 sum of the zip file.
  final String? sourceCodeHash,

  /// Size in bytes of the function .zip file.
  final int? sourceCodeSize,
  final int? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'codeSha256': ?codeSha256,
      'compatibleArchitecture': ?compatibleArchitecture,
      'compatibleArchitectures': ?compatibleArchitectures,
      'compatibleRuntime': ?compatibleRuntime,
      'compatibleRuntimes': ?compatibleRuntimes,
      'createdDate': ?createdDate,
      'description': ?description,
      'id': ?id,
      'layerArn': ?layerArn,
      'layerName': ?layerName,
      'layerVersionArn': ?layerVersionArn,
      'licenseInfo': ?licenseInfo,
      'region': ?region,
      'signingJobArn': ?signingJobArn,
      'signingProfileVersionArn': ?signingProfileVersionArn,
      'sourceCodeHash': ?sourceCodeHash,
      'sourceCodeSize': ?sourceCodeSize,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      codeSha256: pulumi.decodeOptional(map['codeSha256'], pulumi.decodeString),
      compatibleArchitecture: pulumi.decodeOptional(
        map['compatibleArchitecture'],
        pulumi.decodeString,
      ),
      compatibleArchitectures: pulumi.decodeOptional(
        map['compatibleArchitectures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      compatibleRuntime: pulumi.decodeOptional(
        map['compatibleRuntime'],
        pulumi.decodeString,
      ),
      compatibleRuntimes: pulumi.decodeOptional(
        map['compatibleRuntimes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      layerArn: pulumi.decodeOptional(map['layerArn'], pulumi.decodeString),
      layerName: pulumi.decodeOptional(map['layerName'], pulumi.decodeString),
      layerVersionArn: pulumi.decodeOptional(
        map['layerVersionArn'],
        pulumi.decodeString,
      ),
      licenseInfo: pulumi.decodeOptional(
        map['licenseInfo'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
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
      version: pulumi.decodeOptional(map['version'], pulumi.decodeInt),
    );
  }
}

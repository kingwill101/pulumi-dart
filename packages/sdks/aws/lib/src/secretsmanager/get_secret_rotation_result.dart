// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secret_rotation_external_secret_rotation_metadata.dart';
import 'get_secret_rotation_rotation_rule.dart';

/// Result data returned by getSecretRotation.
class const GetSecretRotationResult({
  /// Metadata required by the external secret partner. See `externalSecretRotationMetadata` below.
  final List<GetSecretRotationExternalSecretRotationMetadata>?
  externalSecretRotationMetadatas,

  /// ARN of the IAM role that allows Secrets Manager to rotate the secret held by a third-party partner.
  final String? externalSecretRotationRoleArn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// Whether automatic rotation is enabled for this secret.
  final bool? rotationEnabled,

  /// ARN of the lambda function used for rotation.
  final String? rotationLambdaArn,

  /// Configuration block for rotation rules. See `rotationRules` below.
  final List<GetSecretRotationRotationRule>? rotationRules,
  final String? secretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalSecretRotationMetadatas':
          ?switch (externalSecretRotationMetadatas) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetSecretRotationExternalSecretRotationMetadata,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'externalSecretRotationRoleArn': ?externalSecretRotationRoleArn,
      'id': ?id,
      'region': ?region,
      'rotationEnabled': ?rotationEnabled,
      'rotationLambdaArn': ?rotationLambdaArn,
      'rotationRules': ?switch (rotationRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSecretRotationRotationRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'secretId': ?secretId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalSecretRotationMetadatas: pulumi.decodeOptional(
        map['externalSecretRotationMetadatas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecretRotationExternalSecretRotationMetadata.fromMap,
        ),
      ),
      externalSecretRotationRoleArn: pulumi.decodeOptional(
        map['externalSecretRotationRoleArn'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      rotationEnabled: pulumi.decodeOptional(
        map['rotationEnabled'],
        pulumi.decodeBool,
      ),
      rotationLambdaArn: pulumi.decodeOptional(
        map['rotationLambdaArn'],
        pulumi.decodeString,
      ),
      rotationRules: pulumi.decodeOptional(
        map['rotationRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecretRotationRotationRule.fromMap,
        ),
      ),
      secretId: pulumi.decodeOptional(map['secretId'], pulumi.decodeString),
    );
  }
}

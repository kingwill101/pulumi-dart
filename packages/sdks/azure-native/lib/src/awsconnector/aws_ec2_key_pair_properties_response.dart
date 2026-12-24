// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_response.dart';

/// Definition of awsEc2KeyPair
class AwsEc2KeyPairPropertiesResponse {
  /// Property keyFingerprint
  final pulumi.Input<String?>? keyFingerprint;

  /// The format of the key pair. Default: ``pem``
  final pulumi.Input<String?>? keyFormat;

  /// A unique name for the key pair. Constraints: Up to 255 ASCII characters
  final pulumi.Input<String?>? keyName;

  /// Property keyPairId
  final pulumi.Input<String?>? keyPairId;

  /// The type of key pair. Note that ED25519 keys are not supported for Windows instances. If the ``PublicKeyMaterial`` property is specified, the ``KeyType`` property is ignored, and the key type is inferred from the ``PublicKeyMaterial`` value. Default: ``rsa``
  final pulumi.Input<String?>? keyType;

  /// The public key material. The ``PublicKeyMaterial`` property is used to import a key pair. If this property is not specified, then a new key pair will be created.
  final pulumi.Input<String?>? publicKeyMaterial;

  /// The tags to apply to the key pair.
  final pulumi.Input<List<TagResponse>?>? tags;

  /// Creates a new [AwsEc2KeyPairPropertiesResponse].
  /// [keyFingerprint] Property keyFingerprint
  /// [keyFormat] The format of the key pair. Default: ``pem``
  /// [keyName] A unique name for the key pair. Constraints: Up to 255 ASCII characters
  /// [keyPairId] Property keyPairId
  /// [keyType] The type of key pair. Note that ED25519 keys are not supported for Windows instances. If the ``PublicKeyMaterial`` property is specified, the ``KeyType`` property is ignored, and the key type is inferred from the ``PublicKeyMaterial`` value. Default: ``rsa``
  /// [publicKeyMaterial] The public key material. The ``PublicKeyMaterial`` property is used to import a key pair. If this property is not specified, then a new key pair will be created.
  /// [tags] The tags to apply to the key pair.
  new({
    this.keyFingerprint,
    pulumi.Input<String?>? keyFormat,
    this.keyName,
    this.keyPairId,
    pulumi.Input<String?>? keyType,
    this.publicKeyMaterial,
    this.tags,
  }) : keyFormat = keyFormat ?? pulumi.Input.fromValue('pem'),
       keyType = keyType ?? pulumi.Input.fromValue('rsa');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyFingerprint': ?keyFingerprint,
      'keyFormat': ?keyFormat,
      'keyName': ?keyName,
      'keyPairId': ?keyPairId,
      'keyType': ?keyType,
      'publicKeyMaterial': ?publicKeyMaterial,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyFingerprint: pulumi.decodeOptionalInput(
        map['keyFingerprint'],
        pulumi.decodeString,
      ),
      keyFormat: pulumi.decodeOptionalInput(
        map['keyFormat'],
        pulumi.decodeString,
      ),
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      keyPairId: pulumi.decodeOptionalInput(
        map['keyPairId'],
        pulumi.decodeString,
      ),
      keyType: pulumi.decodeOptionalInput(map['keyType'], pulumi.decodeString),
      publicKeyMaterial: pulumi.decodeOptionalInput(
        map['publicKeyMaterial'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
    );
  }
}

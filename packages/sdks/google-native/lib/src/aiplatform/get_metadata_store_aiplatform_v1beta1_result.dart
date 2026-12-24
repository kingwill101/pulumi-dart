// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_encryption_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_metadata_store_metadata_store_state_response.dart';

/// Result data returned by getMetadataStore.
class const GetMetadataStoreAiplatformV1beta1Result({
  /// Timestamp when this MetadataStore was created.
  final String? createTime,

  /// Description of the MetadataStore.
  final String? description,

  /// Customer-managed encryption key spec for a Metadata Store. If set, this Metadata Store and all sub-resources of this Metadata Store are secured using this key.
  final GoogleCloudAiplatformV1beta1EncryptionSpecResponse? encryptionSpec,

  /// The resource name of the MetadataStore instance.
  final String? name,

  /// State information of the MetadataStore.
  final GoogleCloudAiplatformV1beta1MetadataStoreMetadataStoreStateResponse?
  state,

  /// Timestamp when this MetadataStore was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'encryptionSpec': ?encryptionSpec?.toMap(),
      'name': ?name,
      'state': ?state?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionSpec: pulumi.decodeNullableObject(
        map['encryptionSpec'],
        GoogleCloudAiplatformV1beta1EncryptionSpecResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeNullableObject(
        map['state'],
        GoogleCloudAiplatformV1beta1MetadataStoreMetadataStoreStateResponse
            .fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}

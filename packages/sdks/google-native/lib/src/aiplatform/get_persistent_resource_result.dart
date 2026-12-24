// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_encryption_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_resource_pool_response.dart';
import 'google_cloud_aiplatform_v1beta1_resource_runtime_response.dart';
import 'google_cloud_aiplatform_v1beta1_resource_runtime_spec_response.dart';
import 'google_rpc_status_response_aiplatform_v1beta1.dart';

/// Result data returned by getPersistentResource.
class const GetPersistentResourceResult({
  /// Time when the PersistentResource was created.
  final String? createTime,

  /// Optional. The display name of the PersistentResource. The name can be up to 128 characters long and can consist of any UTF-8 characters.
  final String? displayName,

  /// Optional. Customer-managed encryption key spec for a PersistentResource. If set, this PersistentResource and all sub-resources of this PersistentResource will be secured by this key.
  final GoogleCloudAiplatformV1beta1EncryptionSpecResponse? encryptionSpec,

  /// Only populated when persistent resource's state is `STOPPING` or `ERROR`.
  final GoogleRpcStatusResponseAiplatformV1beta1? error,

  /// Optional. The labels with user-defined metadata to organize PersistentResource. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. See https://goo.gl/xmQnxf for more information and examples of labels.
  final Map<String, String>? labels,

  /// Immutable. Resource name of a PersistentResource.
  final String? name,

  /// Optional. The full name of the Compute Engine [network](/compute/docs/networks-and-firewalls#networks) to peered with Vertex AI to host the persistent resources. For example, `projects/12345/global/networks/myVPC`. [Format](/compute/docs/reference/rest/v1/networks/insert) is of the form `projects/{project}/global/networks/{network}`. Where {project} is a project number, as in `12345`, and {network} is a network name. To specify this field, you must have already [configured VPC Network Peering for Vertex AI](https://cloud.google.com/vertex-ai/docs/general/vpc-peering). If this field is left unspecified, the resources aren't peered with any network.
  final String? network,

  /// Optional. A list of names for the reserved IP ranges under the VPC network that can be used for this persistent resource. If set, we will deploy the persistent resource within the provided IP ranges. Otherwise, the persistent resource is deployed to any IP ranges under the provided VPC network. Example: ['vertex-ai-ip-range'].
  final List<String>? reservedIpRanges,

  /// The spec of the pools of different resources.
  final List<GoogleCloudAiplatformV1beta1ResourcePoolResponse>? resourcePools,

  /// Runtime information of the Persistent Resource.
  final GoogleCloudAiplatformV1beta1ResourceRuntimeResponse? resourceRuntime,

  /// Optional. Persistent Resource runtime spec. For example, used for Ray cluster configuration.
  final GoogleCloudAiplatformV1beta1ResourceRuntimeSpecResponse?
  resourceRuntimeSpec,

  /// Time when the PersistentResource for the first time entered the `RUNNING` state.
  final String? startTime,

  /// The detailed state of a Study.
  final String? state,

  /// Time when the PersistentResource was most recently updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'displayName': ?displayName,
      'encryptionSpec': ?encryptionSpec?.toMap(),
      'error': ?error?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'network': ?network,
      'reservedIpRanges': ?reservedIpRanges,
      'resourcePools': ?switch (resourcePools) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudAiplatformV1beta1ResourcePoolResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceRuntime': ?resourceRuntime?.toMap(),
      'resourceRuntimeSpec': ?resourceRuntimeSpec?.toMap(),
      'startTime': ?startTime,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      encryptionSpec: pulumi.decodeNullableObject(
        map['encryptionSpec'],
        GoogleCloudAiplatformV1beta1EncryptionSpecResponse.fromMap,
      ),
      error: pulumi.decodeNullableObject(
        map['error'],
        GoogleRpcStatusResponseAiplatformV1beta1.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      reservedIpRanges: pulumi.decodeOptional(
        map['reservedIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourcePools: pulumi.decodeOptional(
        map['resourcePools'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1ResourcePoolResponse.fromMap,
        ),
      ),
      resourceRuntime: pulumi.decodeNullableObject(
        map['resourceRuntime'],
        GoogleCloudAiplatformV1beta1ResourceRuntimeResponse.fromMap,
      ),
      resourceRuntimeSpec: pulumi.decodeNullableObject(
        map['resourceRuntimeSpec'],
        GoogleCloudAiplatformV1beta1ResourceRuntimeSpecResponse.fromMap,
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}

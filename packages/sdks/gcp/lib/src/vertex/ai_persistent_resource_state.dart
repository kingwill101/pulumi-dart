// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_persistent_resource_encryption_spec.dart';
import 'ai_persistent_resource_error.dart';
import 'ai_persistent_resource_psc_interface_config.dart';
import 'ai_persistent_resource_resource_pool.dart';
import 'ai_persistent_resource_resource_runtime.dart';
import 'ai_persistent_resource_resource_runtime_spec.dart';

/// Input properties used for looking up and filtering AiPersistentResource resources.
class const AiPersistentResourceState({
  /// Time when the PersistentResource was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The display name of the PersistentResource.
  /// The name can be up to 128 characters long and can consist of any UTF-8
  /// characters.
  final pulumi.Input<String?>? displayName,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Represents a customer-managed encryption key specification that can be
  /// applied to a Vertex AI resource.
  /// Structure is documented below.
  final pulumi.Input<AiPersistentResourceEncryptionSpec?>? encryptionSpec,

  /// The `Status` type defines a logical error model that is suitable for
  /// different programming environments, including REST APIs and RPC APIs. It is
  /// used by [gRPC](https://github.com/grpc). Each `Status` message contains
  /// three pieces of data: error code, error message, and error details.
  /// You can find out more about this error model and how to work with it in the
  /// [API Design Guide](https://cloud.google.com/apis/design/errors).
  /// Structure is documented below.
  final pulumi.Input<List<AiPersistentResourceError>?>? errors,

  /// The labels with user-defined metadata to organize PersistentResource.
  /// Label keys and values can be no longer than 64 characters
  /// (Unicode codepoints), can only contain lowercase letters, numeric
  /// characters, underscores and dashes. International characters are allowed.
  /// See https://goo.gl/xmQnxf for more information and examples of labels.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location of the PersistentResource. eg us-central1
  final pulumi.Input<String?>? location,

  /// The ID to use for the PersistentResource, which become the final component
  /// of the PersistentResource's resource name.
  /// The maximum length is 63 characters, and valid characters
  /// are `/^a-z?$/`.
  final pulumi.Input<String?>? name,

  /// The full name of the Compute Engine
  /// [network](https://www.terraform.io/compute/docs/networks-and-firewalls#networks) to peered with
  /// Vertex AI to host the persistent resources.
  /// For example, `projects/12345/global/networks/myVPC`.
  /// [Format](https://www.terraform.io/compute/docs/reference/rest/v1/networks/insert)
  /// is of the form `projects/{project}/global/networks/{network}`.
  /// Where {project} is a project number, as in `12345`, and {network} is a
  /// network name.
  /// To specify this field, you must have already [configured VPC Network
  /// Peering for Vertex
  /// AI](https://cloud.google.com/vertex-ai/docs/general/vpc-peering).
  /// If this field is left unspecified, the resources aren't peered with any
  /// network.
  final pulumi.Input<String?>? network,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Configuration for PSC-I.
  /// Structure is documented below.
  final pulumi.Input<AiPersistentResourcePscInterfaceConfig?>?
  pscInterfaceConfig,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// A list of names for the reserved IP ranges under the VPC network
  /// that can be used for this persistent resource.
  /// If set, we will deploy the persistent resource within the provided IP
  /// ranges. Otherwise, the persistent resource is deployed to any IP
  /// ranges under the provided VPC network.
  /// Example: ['vertex-ai-ip-range'].
  final pulumi.Input<List<String>?>? reservedIpRanges,

  /// The spec of the pools of different resources.
  /// Structure is documented below.
  final pulumi.Input<List<AiPersistentResourceResourcePool>?>? resourcePools,

  /// Configuration for the runtime on a PersistentResource instance.
  /// Structure is documented below.
  final pulumi.Input<AiPersistentResourceResourceRuntimeSpec?>?
  resourceRuntimeSpec,

  /// Persistent Cluster runtime information as output
  /// Structure is documented below.
  final pulumi.Input<List<AiPersistentResourceResourceRuntime>?>?
  resourceRuntimes,

  /// Reserved for future use.
  final pulumi.Input<bool?>? satisfiesPzi,

  /// Reserved for future use.
  final pulumi.Input<bool?>? satisfiesPzs,

  /// Time when the PersistentResource for the first time entered the `RUNNING`
  /// state.
  final pulumi.Input<String?>? startTime,

  /// The detailed state of a PersistentResource.
  /// Possible values:
  /// PROVISIONING
  /// RUNNING
  /// STOPPING
  /// ERROR
  /// REBOOTING
  /// UPDATING
  final pulumi.Input<String?>? state,

  /// Time when the PersistentResource was most recently updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'effectiveLabels': ?effectiveLabels,
      'encryptionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiPersistentResourceEncryptionSpec,
            Map<String, dynamic>
          >(encryptionSpec, (value) => value.toMap()),
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiPersistentResourceError>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  AiPersistentResourceError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'network': ?network,
      'project': ?project,
      'pscInterfaceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiPersistentResourcePscInterfaceConfig,
            Map<String, dynamic>
          >(pscInterfaceConfig, (value) => value.toMap()),
      'pulumiLabels': ?pulumiLabels,
      'reservedIpRanges': ?reservedIpRanges,
      'resourcePools':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiPersistentResourceResourcePool>,
            List<Map<String, dynamic>>
          >(
            resourcePools,
            (value) =>
                pulumi.Input.encodeList<
                  AiPersistentResourceResourcePool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceRuntimeSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiPersistentResourceResourceRuntimeSpec,
            Map<String, dynamic>
          >(resourceRuntimeSpec, (value) => value.toMap()),
      'resourceRuntimes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiPersistentResourceResourceRuntime>,
            List<Map<String, dynamic>>
          >(
            resourceRuntimes,
            (value) =>
                pulumi.Input.encodeList<
                  AiPersistentResourceResourceRuntime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'satisfiesPzi': ?satisfiesPzi,
      'satisfiesPzs': ?satisfiesPzs,
      'startTime': ?startTime,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      encryptionSpec: pulumi.decodeOptionalObjectInput(
        map['encryptionSpec'],
        AiPersistentResourceEncryptionSpec.fromMap,
      ),
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) =>
            pulumi.decodeObjectList(value, AiPersistentResourceError.fromMap),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pscInterfaceConfig: pulumi.decodeOptionalObjectInput(
        map['pscInterfaceConfig'],
        AiPersistentResourcePscInterfaceConfig.fromMap,
      ),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      reservedIpRanges: pulumi.decodeOptionalInput(
        map['reservedIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourcePools: pulumi.decodeOptionalInput(
        map['resourcePools'],
        (value) => pulumi.decodeObjectList(
          value,
          AiPersistentResourceResourcePool.fromMap,
        ),
      ),
      resourceRuntimeSpec: pulumi.decodeOptionalObjectInput(
        map['resourceRuntimeSpec'],
        AiPersistentResourceResourceRuntimeSpec.fromMap,
      ),
      resourceRuntimes: pulumi.decodeOptionalInput(
        map['resourceRuntimes'],
        (value) => pulumi.decodeObjectList(
          value,
          AiPersistentResourceResourceRuntime.fromMap,
        ),
      ),
      satisfiesPzi: pulumi.decodeOptionalInput(
        map['satisfiesPzi'],
        pulumi.decodeBool,
      ),
      satisfiesPzs: pulumi.decodeOptionalInput(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}

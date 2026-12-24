// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_gce_setup.dart';
import 'instance_upgrade_history.dart';

/// Input properties used for looking up and filtering Instance resources.
class const InstanceState({
  /// An RFC3339 timestamp in UTC time. This in the format of yyyy-MM-ddTHH:mm:ss.SSSZ.
  /// The milliseconds portion (".SSS") is optional.
  final pulumi.Input<String?>? createTime,

  /// Output only. Email address of entity that sent original CreateInstance request.
  final pulumi.Input<String?>? creator,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Desired state of the Workbench Instance. Set this field to `ACTIVE` to start the Instance, and `STOPPED` to stop the Instance.
  final pulumi.Input<String?>? desiredState,

  /// Optional. If true, the workbench instance will not register with the proxy.
  final pulumi.Input<bool?>? disableProxyAccess,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Optional. If true, deletion protection will be enabled for this Workbench Instance.
  final pulumi.Input<bool?>? enableDeletionProtection,

  /// Flag to enable managed end user credentials for the instance.
  final pulumi.Input<bool?>? enableManagedEuc,

  /// Flag that specifies that a notebook can be accessed with third party
  /// identity provider.
  final pulumi.Input<bool?>? enableThirdPartyIdentity,

  /// The definition of how to configure a VM instance outside of Resources and Identity.
  /// Structure is documented below.
  final pulumi.Input<InstanceGceSetup?>? gceSetup,

  /// 'Output only. Additional information about instance health. Example:
  /// healthInfo": { "dockerProxyAgentStatus": "1", "dockerStatus": "1", "jupyterlabApiStatus":
  /// "-1", "jupyterlabStatus": "-1", "updated": "2020-10-18 09:40:03.573409" }'
  final pulumi.Input<List<Map<String, dynamic>>?>? healthInfos,

  /// Output only. Instance health_state.
  final pulumi.Input<String?>? healthState,

  /// Required. User-defined unique ID of this instance.
  final pulumi.Input<String?>? instanceId,

  /// 'Optional. Input only. The owner of this instance after creation. Format:
  /// `alias@example.com` Currently supports one owner only. If not specified, all of
  /// the service account users of your VM instance''s service account can use the instance.
  /// If specified, sets the access mode to `Single user`. For more details, see
  /// https://cloud.google.com/vertex-ai/docs/workbench/instances/manage-access-jupyterlab'
  final pulumi.Input<List<String>?>? instanceOwners,

  /// Optional. Labels to apply to this instance. These can be later modified
  /// by the UpdateInstance method.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Part of `parent`. See documentation of `projectsId`.
  final pulumi.Input<String?>? location,

  /// The name of this workbench instance. Format: `projects/{project_id}/locations/{location}/instances/{instance_id}`
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Output only. The proxy endpoint that is used to access the Jupyter notebook.
  final pulumi.Input<String?>? proxyUri,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// (Output)
  /// Output only. The state of this instance upgrade history entry.
  final pulumi.Input<String?>? state,

  /// An RFC3339 timestamp in UTC time. This in the format of yyyy-MM-ddTHH:mm:ss.SSSZ.
  /// The milliseconds portion (".SSS") is optional.
  final pulumi.Input<String?>? updateTime,

  /// Output only. The upgrade history of this instance.
  /// Structure is documented below.
  final pulumi.Input<List<InstanceUpgradeHistory>?>? upgradeHistories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'creator': ?creator,
      'deletionPolicy': ?deletionPolicy,
      'desiredState': ?desiredState,
      'disableProxyAccess': ?disableProxyAccess,
      'effectiveLabels': ?effectiveLabels,
      'enableDeletionProtection': ?enableDeletionProtection,
      'enableManagedEuc': ?enableManagedEuc,
      'enableThirdPartyIdentity': ?enableThirdPartyIdentity,
      'gceSetup':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGceSetup,
            Map<String, dynamic>
          >(gceSetup, (value) => value.toMap()),
      'healthInfos': ?healthInfos,
      'healthState': ?healthState,
      'instanceId': ?instanceId,
      'instanceOwners': ?instanceOwners,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'proxyUri': ?proxyUri,
      'pulumiLabels': ?pulumiLabels,
      'state': ?state,
      'updateTime': ?updateTime,
      'upgradeHistories':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceUpgradeHistory>,
            List<Map<String, dynamic>>
          >(
            upgradeHistories,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceUpgradeHistory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      creator: pulumi.decodeOptionalInput(map['creator'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      desiredState: pulumi.decodeOptionalInput(
        map['desiredState'],
        pulumi.decodeString,
      ),
      disableProxyAccess: pulumi.decodeOptionalInput(
        map['disableProxyAccess'],
        pulumi.decodeBool,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      enableDeletionProtection: pulumi.decodeOptionalInput(
        map['enableDeletionProtection'],
        pulumi.decodeBool,
      ),
      enableManagedEuc: pulumi.decodeOptionalInput(
        map['enableManagedEuc'],
        pulumi.decodeBool,
      ),
      enableThirdPartyIdentity: pulumi.decodeOptionalInput(
        map['enableThirdPartyIdentity'],
        pulumi.decodeBool,
      ),
      gceSetup: pulumi.decodeOptionalObjectInput(
        map['gceSetup'],
        InstanceGceSetup.fromMap,
      ),
      healthInfos: pulumi.decodeOptionalInput(
        map['healthInfos'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
      healthState: pulumi.decodeOptionalInput(
        map['healthState'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      instanceOwners: pulumi.decodeOptionalInput(
        map['instanceOwners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      proxyUri: pulumi.decodeOptionalInput(
        map['proxyUri'],
        pulumi.decodeString,
      ),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      upgradeHistories: pulumi.decodeOptionalInput(
        map['upgradeHistories'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceUpgradeHistory.fromMap),
      ),
    );
  }
}

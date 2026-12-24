// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_gce_setup.dart';

/// {@template pulumi_workbench_instance_instance_args_doc}
/// The set of arguments for Instance.
/// {@endtemplate}
/// {@macro pulumi_workbench_instance_instance_args_doc}
class const InstanceArgs({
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
  required final pulumi.Input<String> location,

  /// The name of this workbench instance. Format: `projects/{project_id}/locations/{location}/instances/{instance_id}`
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'desiredState': ?desiredState,
      'disableProxyAccess': ?disableProxyAccess,
      'enableDeletionProtection': ?enableDeletionProtection,
      'enableManagedEuc': ?enableManagedEuc,
      'enableThirdPartyIdentity': ?enableThirdPartyIdentity,
      'gceSetup':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGceSetup,
            Map<String, dynamic>
          >(gceSetup, (value) => value.toMap()),
      'instanceId': ?instanceId,
      'instanceOwners': ?instanceOwners,
      'labels': ?labels,
      'location': location,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}

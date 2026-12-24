// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_action.dart';
import 'prevention_discovery_config_org_config.dart';
import 'prevention_discovery_config_other_cloud_starting_location.dart';
import 'prevention_discovery_config_target.dart';

/// {@template pulumi_dataloss_prevention_discovery_config_prevention_discovery_config_args_doc}
/// The set of arguments for PreventionDiscoveryConfig.
/// {@endtemplate}
/// {@macro pulumi_dataloss_prevention_discovery_config_prevention_discovery_config_args_doc}
class const PreventionDiscoveryConfigArgs({
  /// Actions to execute at the completion of scanning
  /// Structure is documented below.
  final pulumi.Input<List<PreventionDiscoveryConfigAction>?>? actions,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Display Name (max 1000 Chars)
  final pulumi.Input<String?>? displayName,

  /// Detection logic for profile generation
  final pulumi.Input<List<String>?>? inspectTemplates,

  /// Location to create the discovery config in.
  required final pulumi.Input<String> location,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<PreventionDiscoveryConfigOrgConfig?>? orgConfig,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<PreventionDiscoveryConfigOtherCloudStartingLocation?>?
  otherCloudStartingLocation,

  /// The parent of the discovery config in any of the following formats:
  /// * `projects/{{project}}/locations/{{location}}`
  /// * `organizations/{{organization_id}}/locations/{{location}}`
  required final pulumi.Input<String> parent,

  /// Required. A status for this configuration
  /// Possible values are: `RUNNING`, `PAUSED`.
  final pulumi.Input<String?>? status,

  /// Target to match against for determining what to scan and how frequently
  /// Structure is documented below.
  final pulumi.Input<List<PreventionDiscoveryConfigTarget>?>? targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PreventionDiscoveryConfigAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionDiscoveryConfigAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'inspectTemplates': ?inspectTemplates,
      'location': location,
      'orgConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigOrgConfig,
            Map<String, dynamic>
          >(orgConfig, (value) => value.toMap()),
      'otherCloudStartingLocation':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigOtherCloudStartingLocation,
            Map<String, dynamic>
          >(otherCloudStartingLocation, (value) => value.toMap()),
      'parent': parent,
      'status': ?status,
      'targets':
          ?pulumi.Input.mapOptionalInputValue<
            List<PreventionDiscoveryConfigTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionDiscoveryConfigTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionDiscoveryConfigAction.fromMap,
        ),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      inspectTemplates: pulumi.decodeOptionalInput(
        map['inspectTemplates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      orgConfig: pulumi.decodeOptionalObjectInput(
        map['orgConfig'],
        PreventionDiscoveryConfigOrgConfig.fromMap,
      ),
      otherCloudStartingLocation: pulumi.decodeOptionalObjectInput(
        map['otherCloudStartingLocation'],
        PreventionDiscoveryConfigOtherCloudStartingLocation.fromMap,
      ),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      targets: pulumi.decodeOptionalInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionDiscoveryConfigTarget.fromMap,
        ),
      ),
    );
  }
}

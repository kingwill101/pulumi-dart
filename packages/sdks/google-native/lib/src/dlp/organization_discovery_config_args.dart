// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_data_profile_action.dart';
import 'google_privacy_dlp_v2_discovery_target.dart';
import 'google_privacy_dlp_v2_org_config.dart';
import 'organization_discovery_config_status.dart';

/// {@template pulumi_dlp_v2_organization_discovery_config_args_doc}
/// The set of arguments for OrganizationDiscoveryConfig.
/// {@endtemplate}
/// {@macro pulumi_dlp_v2_organization_discovery_config_args_doc}
class const OrganizationDiscoveryConfigArgs({
  /// Actions to execute at the completion of scanning.
  final pulumi.Input<List<GooglePrivacyDlpV2DataProfileAction>?>? actions,

  /// The config ID can contain uppercase and lowercase letters, numbers, and hyphens; that is, it must match the regular expression: `[a-zA-Z\d-_]+`. The maximum length is 100 characters. Can be empty to allow the system to generate one.
  final pulumi.Input<String?>? configId,

  /// Display name (max 100 chars)
  final pulumi.Input<String?>? displayName,

  /// Detection logic for profile generation. Not all template features are used by Discovery. FindingLimits, include_quote and exclude_info_types have no impact on Discovery. Multiple templates may be provided if there is data in multiple regions. At most one template must be specified per-region (including "global"). Each region is scanned using the applicable template. If no region-specific template is specified, but a "global" template is specified, it will be copied to that region and used instead. If no global or region-specific template is provided for a region with data, that region's data will not be scanned. For more information, see https://cloud.google.com/dlp/docs/data-profiles#data-residency.
  final pulumi.Input<List<String>?>? inspectTemplates,
  final pulumi.Input<String?>? location,

  /// Unique resource name for the DiscoveryConfig, assigned by the service when the DiscoveryConfig is created, for example `projects/dlp-test-project/locations/global/discoveryConfigs/53234423`.
  final pulumi.Input<String?>? name,

  /// Only set when the parent is an org.
  final pulumi.Input<GooglePrivacyDlpV2OrgConfig?>? orgConfig,
  required final pulumi.Input<String> organizationId,

  /// A status for this configuration.
  required final pulumi.Input<OrganizationDiscoveryConfigStatus> status,

  /// Target to match against for determining what to scan and how frequently.
  final pulumi.Input<List<GooglePrivacyDlpV2DiscoveryTarget>?>? targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GooglePrivacyDlpV2DataProfileAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2DataProfileAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configId': ?configId,
      'displayName': ?displayName,
      'inspectTemplates': ?inspectTemplates,
      'location': ?location,
      'name': ?name,
      'orgConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2OrgConfig,
            Map<String, dynamic>
          >(orgConfig, (value) => value.toMap()),
      'organizationId': organizationId,
      'status':
          pulumi.Input.mapInputValue<OrganizationDiscoveryConfigStatus, String>(
            status,
            (value) => value.wireValue,
          ),
      'targets':
          ?pulumi.Input.mapOptionalInputValue<
            List<GooglePrivacyDlpV2DiscoveryTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2DiscoveryTarget,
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
          GooglePrivacyDlpV2DataProfileAction.fromMap,
        ),
      ),
      configId: pulumi.decodeOptionalInput(
        map['configId'],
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      orgConfig: pulumi.decodeOptionalObjectInput(
        map['orgConfig'],
        GooglePrivacyDlpV2OrgConfig.fromMap,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeEnumInput(
        map['status'],
        OrganizationDiscoveryConfigStatus.fromValue,
      ),
      targets: pulumi.decodeOptionalInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2DiscoveryTarget.fromMap,
        ),
      ),
    );
  }
}

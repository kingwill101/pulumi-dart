// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_patch_baseline_approval_rule.dart';
import 'get_patch_baseline_global_filter.dart';
import 'get_patch_baseline_source.dart';

/// Result data returned by getPatchBaseline.
class const GetPatchBaselineResult({
  /// List of rules used to include patches in the baseline.
  final List<GetPatchBaselineApprovalRule>? approvalRules,

  /// List of explicitly approved patches for the baseline.
  final List<String>? approvedPatches,

  /// Compliance level for approved patches.
  final String? approvedPatchesComplianceLevel,

  /// Indicates whether the list of approved patches includes non-security updates that should be applied to the instances.
  final bool? approvedPatchesEnableNonSecurity,

  /// Indicates the compliance status of managed nodes for which security-related patches are available but were not approved. Supported for Windows Server managed nodes only.
  final String? availableSecurityUpdatesComplianceStatus,
  final bool? defaultBaseline,

  /// Description of the baseline.
  final String? description,

  /// Set of global filters used to exclude patches from the baseline.
  final List<GetPatchBaselineGlobalFilter>? globalFilters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// JSON representation of the baseline.
  final String? json,

  /// Name specified to identify the patch source.
  final String? name,
  final String? namePrefix,
  final String? operatingSystem,
  final String? owner,
  final String? region,

  /// List of rejected patches.
  final List<String>? rejectedPatches,

  /// Action specified to take on patches included in the `rejectedPatches` list.
  final String? rejectedPatchesAction,

  /// Information about the patches to use to update the managed nodes, including target operating systems and source repositories.
  final List<GetPatchBaselineSource>? sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalRules': ?switch (approvalRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPatchBaselineApprovalRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'approvedPatches': ?approvedPatches,
      'approvedPatchesComplianceLevel': ?approvedPatchesComplianceLevel,
      'approvedPatchesEnableNonSecurity': ?approvedPatchesEnableNonSecurity,
      'availableSecurityUpdatesComplianceStatus':
          ?availableSecurityUpdatesComplianceStatus,
      'defaultBaseline': ?defaultBaseline,
      'description': ?description,
      'globalFilters': ?switch (globalFilters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPatchBaselineGlobalFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'json': ?json,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'operatingSystem': ?operatingSystem,
      'owner': ?owner,
      'region': ?region,
      'rejectedPatches': ?rejectedPatches,
      'rejectedPatchesAction': ?rejectedPatchesAction,
      'sources': ?switch (sources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPatchBaselineSource, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalRules: pulumi.decodeOptional(
        map['approvalRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPatchBaselineApprovalRule.fromMap,
        ),
      ),
      approvedPatches: pulumi.decodeOptional(
        map['approvedPatches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      approvedPatchesComplianceLevel: pulumi.decodeOptional(
        map['approvedPatchesComplianceLevel'],
        pulumi.decodeString,
      ),
      approvedPatchesEnableNonSecurity: pulumi.decodeOptional(
        map['approvedPatchesEnableNonSecurity'],
        pulumi.decodeBool,
      ),
      availableSecurityUpdatesComplianceStatus: pulumi.decodeOptional(
        map['availableSecurityUpdatesComplianceStatus'],
        pulumi.decodeString,
      ),
      defaultBaseline: pulumi.decodeOptional(
        map['defaultBaseline'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      globalFilters: pulumi.decodeOptional(
        map['globalFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPatchBaselineGlobalFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      json: pulumi.decodeOptional(map['json'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptional(map['namePrefix'], pulumi.decodeString),
      operatingSystem: pulumi.decodeOptional(
        map['operatingSystem'],
        pulumi.decodeString,
      ),
      owner: pulumi.decodeOptional(map['owner'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      rejectedPatches: pulumi.decodeOptional(
        map['rejectedPatches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rejectedPatchesAction: pulumi.decodeOptional(
        map['rejectedPatchesAction'],
        pulumi.decodeString,
      ),
      sources: pulumi.decodeOptional(
        map['sources'],
        (value) =>
            pulumi.decodeObjectList(value, GetPatchBaselineSource.fromMap),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'patch_baseline_approval_rule.dart';
import 'patch_baseline_global_filter.dart';
import 'patch_baseline_source.dart';

/// Input properties used for looking up and filtering PatchBaseline resources.
class const PatchBaselineState({
  /// Set of rules used to include patches in the baseline. Up to 10 approval rules can be specified. See `approvalRule` below.
  final pulumi.Input<List<PatchBaselineApprovalRule>?>? approvalRules,

  /// List of explicitly approved patches for the baseline. Cannot be specified with `approvalRule`.
  final pulumi.Input<List<String>?>? approvedPatches,

  /// Compliance level for approved patches. This means that if an approved patch is reported as missing, this is the severity of the compliance violation. Valid values are `CRITICAL`, `HIGH`, `MEDIUM`, `LOW`, `INFORMATIONAL`, `UNSPECIFIED`. The default value is `UNSPECIFIED`.
  final pulumi.Input<String?>? approvedPatchesComplianceLevel,

  /// Whether the list of approved patches includes non-security updates that should be applied to the instances. Applies to Linux instances only.
  final pulumi.Input<bool?>? approvedPatchesEnableNonSecurity,

  /// ARN of the baseline.
  final pulumi.Input<String?>? arn,

  /// Indicates the compliance status of managed nodes for which security-related patches are available but were not approved. Supported for Windows Server managed nodes only. Valid values are `COMPLIANT`, `NON_COMPLIANT`.
  final pulumi.Input<String?>? availableSecurityUpdatesComplianceStatus,

  /// Description of the patch baseline.
  final pulumi.Input<String?>? description,

  /// Set of global filters used to exclude patches from the baseline. Up to 4 global filters can be specified using Key/Value pairs. Valid Keys are `PRODUCT`, `CLASSIFICATION`, `MSRC_SEVERITY`, and `PATCH_ID`.
  final pulumi.Input<List<PatchBaselineGlobalFilter>?>? globalFilters,

  /// JSON definition of the baseline.
  final pulumi.Input<String?>? json,

  /// Name of the patch baseline.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Operating system the patch baseline applies to. Valid values are `ALMA_LINUX`, `AMAZON_LINUX`, `AMAZON_LINUX_2`, `AMAZON_LINUX_2022`, `AMAZON_LINUX_2023`, `CENTOS`, `DEBIAN`, `MACOS`, `ORACLE_LINUX`, `RASPBIAN`, `REDHAT_ENTERPRISE_LINUX`, `ROCKY_LINUX`, `SUSE`, `UBUNTU`, and `WINDOWS`. The default value is `WINDOWS`.
  final pulumi.Input<String?>? operatingSystem,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of rejected patches.
  final pulumi.Input<List<String>?>? rejectedPatches,

  /// Action for Patch Manager to take on patches included in the `rejectedPatches` list. Valid values are `ALLOW_AS_DEPENDENCY` and `BLOCK`.
  final pulumi.Input<String?>? rejectedPatchesAction,

  /// Configuration block with alternate sources for patches. Applies to Linux instances only. See `source` below.
  final pulumi.Input<List<PatchBaselineSource>?>? sources,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<PatchBaselineApprovalRule>,
            List<Map<String, dynamic>>
          >(
            approvalRules,
            (value) =>
                pulumi.Input.encodeList<
                  PatchBaselineApprovalRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'approvedPatches': ?approvedPatches,
      'approvedPatchesComplianceLevel': ?approvedPatchesComplianceLevel,
      'approvedPatchesEnableNonSecurity': ?approvedPatchesEnableNonSecurity,
      'arn': ?arn,
      'availableSecurityUpdatesComplianceStatus':
          ?availableSecurityUpdatesComplianceStatus,
      'description': ?description,
      'globalFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<PatchBaselineGlobalFilter>,
            List<Map<String, dynamic>>
          >(
            globalFilters,
            (value) =>
                pulumi.Input.encodeList<
                  PatchBaselineGlobalFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'json': ?json,
      'name': ?name,
      'operatingSystem': ?operatingSystem,
      'region': ?region,
      'rejectedPatches': ?rejectedPatches,
      'rejectedPatchesAction': ?rejectedPatchesAction,
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<PatchBaselineSource>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  PatchBaselineSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalRules: pulumi.decodeOptionalInput(
        map['approvalRules'],
        (value) =>
            pulumi.decodeObjectList(value, PatchBaselineApprovalRule.fromMap),
      ),
      approvedPatches: pulumi.decodeOptionalInput(
        map['approvedPatches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      approvedPatchesComplianceLevel: pulumi.decodeOptionalInput(
        map['approvedPatchesComplianceLevel'],
        pulumi.decodeString,
      ),
      approvedPatchesEnableNonSecurity: pulumi.decodeOptionalInput(
        map['approvedPatchesEnableNonSecurity'],
        pulumi.decodeBool,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availableSecurityUpdatesComplianceStatus: pulumi.decodeOptionalInput(
        map['availableSecurityUpdatesComplianceStatus'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      globalFilters: pulumi.decodeOptionalInput(
        map['globalFilters'],
        (value) =>
            pulumi.decodeObjectList(value, PatchBaselineGlobalFilter.fromMap),
      ),
      json: pulumi.decodeOptionalInput(map['json'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      operatingSystem: pulumi.decodeOptionalInput(
        map['operatingSystem'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rejectedPatches: pulumi.decodeOptionalInput(
        map['rejectedPatches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rejectedPatchesAction: pulumi.decodeOptionalInput(
        map['rejectedPatchesAction'],
        pulumi.decodeString,
      ),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(value, PatchBaselineSource.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

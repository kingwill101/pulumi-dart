// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gcpolicy_max_age.dart';
import 'gcpolicy_max_version.dart';

/// {@template pulumi_bigtable_g_cpolicy_gcpolicy_args_doc}
/// The set of arguments for GCPolicy.
/// {@endtemplate}
/// {@macro pulumi_bigtable_g_cpolicy_gcpolicy_args_doc}
class const GCPolicyArgs({
  /// The name of the column family.
  required final pulumi.Input<String> columnFamily,

  /// The deletion policy for the GC policy. Setting ABANDON allows the resource
  /// to be abandoned rather than deleted. This is useful for GC policy as it cannot be deleted
  /// in a replicated instance.
  ///
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "DELETE" or "", deleting the resource is allowed.
  ///
  /// Possible values: PREVENT, ABANDON, DELETE.
  final pulumi.Input<String?>? deletionPolicy,

  /// Serialized JSON object to represent a more complex GC policy. Conflicts with `mode`, `maxAge` and `maxVersion`. Conflicts with `mode`, `maxAge` and `maxVersion`.
  final pulumi.Input<String?>? gcRules,

  /// Boolean for whether to allow ignoring warnings when updating the gc policy.
  /// Setting this to `true` allows relaxing the gc policy for replicated clusters by up to 90 days, but keep in mind this may increase how long clusters are inconsistent. Make sure
  /// you understand the risks listed at https://cloud.google.com/bigtable/docs/garbage-collection#increasing before setting this option.
  ///
  /// -----
  final pulumi.Input<bool?>? ignoreWarnings,

  /// The name of the Bigtable instance.
  required final pulumi.Input<String> instanceName,

  /// GC policy that applies to all cells older than the given age. Structure is documented below.
  final pulumi.Input<GCPolicyMaxAge?>? maxAge,

  /// GC policy that applies to all versions of a cell except for the most recent. Structure is documented below.
  final pulumi.Input<List<GCPolicyMaxVersion>?>? maxVersions,

  /// If multiple policies are set, you should choose between `UNION` OR `INTERSECTION`.
  final pulumi.Input<String?>? mode,

  /// The ID of the project in which the resource belongs. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The name of the table.
  required final pulumi.Input<String> table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnFamily': columnFamily,
      'deletionPolicy': ?deletionPolicy,
      'gcRules': ?gcRules,
      'ignoreWarnings': ?ignoreWarnings,
      'instanceName': instanceName,
      'maxAge':
          ?pulumi.Input.mapOptionalInputValue<
            GCPolicyMaxAge,
            Map<String, dynamic>
          >(maxAge, (value) => value.toMap()),
      'maxVersions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GCPolicyMaxVersion>,
            List<Map<String, dynamic>>
          >(
            maxVersions,
            (value) =>
                pulumi.Input.encodeList<
                  GCPolicyMaxVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mode': ?mode,
      'project': ?project,
      'table': table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnFamily: pulumi.decodeInput(
        map['columnFamily'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      gcRules: pulumi.decodeOptionalInput(map['gcRules'], pulumi.decodeString),
      ignoreWarnings: pulumi.decodeOptionalInput(
        map['ignoreWarnings'],
        pulumi.decodeBool,
      ),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      maxAge: pulumi.decodeOptionalObjectInput(
        map['maxAge'],
        GCPolicyMaxAge.fromMap,
      ),
      maxVersions: pulumi.decodeOptionalInput(
        map['maxVersions'],
        (value) => pulumi.decodeObjectList(value, GCPolicyMaxVersion.fromMap),
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
    );
  }
}

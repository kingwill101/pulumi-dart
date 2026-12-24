// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_organization_exclusion_organization_exclusion_args_doc}
/// The set of arguments for OrganizationExclusion.
/// {@endtemplate}
/// {@macro pulumi_logging_organization_exclusion_organization_exclusion_args_doc}
class const OrganizationExclusionArgs({
  /// A human-readable description.
  final pulumi.Input<String?>? description,

  /// Whether this exclusion rule should be disabled or not. This defaults to
  /// false.
  final pulumi.Input<bool?>? disabled,

  /// The filter to apply when excluding logs. Only log entries that match the filter are excluded.
  /// See [Advanced Log Filters](https://cloud.google.com/logging/docs/view/advanced-filters) for information on how to
  /// write a filter.
  required final pulumi.Input<String> filter,

  /// The name of the logging exclusion.
  final pulumi.Input<String?>? name,

  /// The organization to create the exclusion in.
  required final pulumi.Input<String> orgId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'disabled': ?disabled,
      'filter': filter,
      'name': ?name,
      'orgId': orgId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      orgId: pulumi.decodeInput(map['orgId'], pulumi.decodeString),
    );
  }
}

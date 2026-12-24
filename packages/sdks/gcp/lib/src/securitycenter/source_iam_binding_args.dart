// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_iam_binding_condition.dart';

/// {@template pulumi_securitycenter_source_iam_binding_source_iam_binding_args_doc}
/// The set of arguments for SourceIamBinding.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_source_iam_binding_source_iam_binding_args_doc}
class const SourceIamBindingArgs({
  final pulumi.Input<SourceIamBindingCondition?>? condition,
  required final pulumi.Input<List<String>> members,

  /// The organization whose Cloud Security Command Center the Source
  /// lives in.
  required final pulumi.Input<String> organization,
  required final pulumi.Input<String> role,
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            SourceIamBindingCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'members': members,
      'organization': organization,
      'role': role,
      'source': source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        SourceIamBindingCondition.fromMap,
      ),
      members: pulumi.decodeInput(
        map['members'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
    );
  }
}

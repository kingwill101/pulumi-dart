// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_stack_tag_args_doc}
/// The set of arguments for StackTag.
/// {@endtemplate}
/// {@macro pulumi_index_stack_tag_args_doc}
class const StackTagArgs({
  /// Name of the tag. The 'key' part of the key=value pair
  required final pulumi.Input<String> name,

  /// Organization name.
  required final pulumi.Input<String> organization,

  /// Project name.
  required final pulumi.Input<String> project,

  /// Stack name.
  required final pulumi.Input<String> stack,

  /// Value of the tag. The 'value' part of the key=value pair
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'organization': organization,
      'project': project,
      'stack': stack,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      stack: pulumi.decodeInput(map['stack'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}

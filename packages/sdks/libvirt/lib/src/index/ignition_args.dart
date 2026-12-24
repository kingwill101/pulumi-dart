// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_ignition_ignition_args_doc}
/// The set of arguments for Ignition.
/// {@endtemplate}
/// {@macro pulumi_index_ignition_ignition_args_doc}
class const IgnitionArgs({
  /// Ignition configuration content (JSON)
  required final pulumi.Input<String> content,

  /// Name for this ignition resource
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': content, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}

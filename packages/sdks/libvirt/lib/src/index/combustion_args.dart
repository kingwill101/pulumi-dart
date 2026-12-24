// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_combustion_combustion_args_doc}
/// The set of arguments for Combustion.
/// {@endtemplate}
/// {@macro pulumi_index_combustion_combustion_args_doc}
class const CombustionArgs({
  /// Combustion script content (shell script)
  required final pulumi.Input<String> content,

  /// Name for this combustion resource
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

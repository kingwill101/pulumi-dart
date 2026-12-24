// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const Workspaces({
  /// The full name of one remote workspace. When configured, only the default workspace can be used. This option conflicts with prefix.
  final pulumi.Input<String?>? name,

  /// A prefix used in the names of one or more remote workspaces, all of which can be used with this configuration. The full workspace names are used in HCP Terraform, and the short names (minus the prefix) are used on the command line for Terraform CLI workspaces. If omitted, only the default workspace can be used. This option conflicts with name.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'prefix': ?prefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}

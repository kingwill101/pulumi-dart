// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_action_gateway_toolbelt_get_action_gateway_toolbelt_args_doc}
/// Arguments for getActionGatewayToolbelt.
/// {@endtemplate}
/// {@macro pulumi_index_get_action_gateway_toolbelt_get_action_gateway_toolbelt_args_doc}
class const GetActionGatewayToolbeltArgs({
  /// The name of the toolbelt.
  required final pulumi.Input<String> name,

  /// The version to read. Defaults to the latest version. A deleted toolbelt can only be read by an explicit version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'version': ?version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

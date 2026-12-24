// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_page_shield_scripts_get_page_shield_scripts_args_doc}
/// Arguments for getPageShieldScripts.
/// {@endtemplate}
/// {@macro pulumi_index_get_page_shield_scripts_get_page_shield_scripts_args_doc}
class const GetPageShieldScriptsArgs({
  /// Identifier
  required final pulumi.Input<String> scriptId,

  /// Identifier
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scriptId': scriptId, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scriptId: pulumi.decodeInput(map['scriptId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

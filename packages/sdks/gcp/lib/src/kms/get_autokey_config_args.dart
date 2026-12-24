// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kms_get_autokey_config_get_autokey_config_args_doc}
/// Arguments for getAutokeyConfig.
/// {@endtemplate}
/// {@macro pulumi_kms_get_autokey_config_get_autokey_config_args_doc}
class const GetAutokeyConfigArgs({
  /// The folder in which the AutokeyConfig is configured. If it
  /// is not provided, the provider folder is used.
  required final pulumi.Input<String> folder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'folder': folder};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(folder: pulumi.decodeInput(map['folder'], pulumi.decodeString));
  }
}

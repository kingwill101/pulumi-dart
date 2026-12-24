// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_hyperdrive_config_get_hyperdrive_config_args_doc}
/// Arguments for getHyperdriveConfig.
/// {@endtemplate}
/// {@macro pulumi_index_get_hyperdrive_config_get_hyperdrive_config_args_doc}
class const GetHyperdriveConfigArgs({
  /// Define configurations using a unique string identifier.
  final pulumi.Input<String?>? accountId,

  /// Define configurations using a unique string identifier.
  required final pulumi.Input<String> hyperdriveId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'hyperdriveId': hyperdriveId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      hyperdriveId: pulumi.decodeInput(
        map['hyperdriveId'],
        pulumi.decodeString,
      ),
    );
  }
}

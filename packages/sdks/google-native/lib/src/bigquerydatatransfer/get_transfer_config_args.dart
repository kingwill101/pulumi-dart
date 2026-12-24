// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bigquerydatatransfer_v1_get_transfer_config_args_doc}
/// Arguments for getTransferConfig.
/// {@endtemplate}
/// {@macro pulumi_bigquerydatatransfer_v1_get_transfer_config_args_doc}
class const GetTransferConfigArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> transferConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'transferConfigId': transferConfigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      transferConfigId: pulumi.decodeInput(
        map['transferConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}

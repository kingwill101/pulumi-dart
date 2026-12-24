// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vmwareengine_v1_get_hcx_activation_key_args_doc}
/// Arguments for getHcxActivationKey.
/// {@endtemplate}
/// {@macro pulumi_vmwareengine_v1_get_hcx_activation_key_args_doc}
class const GetHcxActivationKeyArgs({
  required final pulumi.Input<String> hcxActivationKeyId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> privateCloudId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hcxActivationKeyId': hcxActivationKeyId,
      'location': location,
      'privateCloudId': privateCloudId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hcxActivationKeyId: pulumi.decodeInput(
        map['hcxActivationKeyId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      privateCloudId: pulumi.decodeInput(
        map['privateCloudId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}

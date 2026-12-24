// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_billingbenefits_get_macc_args_doc}
/// Arguments for getMacc.
/// {@endtemplate}
/// {@macro pulumi_billingbenefits_get_macc_args_doc}
class const GetMaccArgs({
  /// Name of primary MACC.
  required final pulumi.Input<String> maccName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maccName': maccName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maccName: pulumi.decodeInput(map['maccName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

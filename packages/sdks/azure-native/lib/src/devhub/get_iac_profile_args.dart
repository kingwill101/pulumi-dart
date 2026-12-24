// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devhub_get_iac_profile_args_doc}
/// Arguments for getIacProfile.
/// {@endtemplate}
/// {@macro pulumi_devhub_get_iac_profile_args_doc}
class const GetIacProfileArgs({
  /// The name of the IacProfile.
  required final pulumi.Input<String> iacProfileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iacProfileName': iacProfileName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iacProfileName: pulumi.decodeInput(
        map['iacProfileName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

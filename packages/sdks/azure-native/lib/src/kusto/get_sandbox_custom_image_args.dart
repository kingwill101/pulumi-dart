// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kusto_get_sandbox_custom_image_args_doc}
/// Arguments for getSandboxCustomImage.
/// {@endtemplate}
/// {@macro pulumi_kusto_get_sandbox_custom_image_args_doc}
class const GetSandboxCustomImageArgs({
  /// The name of the Kusto cluster.
  required final pulumi.Input<String> clusterName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the sandbox custom image.
  required final pulumi.Input<String> sandboxCustomImageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'resourceGroupName': resourceGroupName,
      'sandboxCustomImageName': sandboxCustomImageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sandboxCustomImageName: pulumi.decodeInput(
        map['sandboxCustomImageName'],
        pulumi.decodeString,
      ),
    );
  }
}

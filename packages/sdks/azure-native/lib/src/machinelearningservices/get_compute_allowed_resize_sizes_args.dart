// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_machinelearningservices_get_compute_allowed_resize_sizes_args_doc}
/// Arguments for getComputeAllowedResizeSizes.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_get_compute_allowed_resize_sizes_args_doc}
class const GetComputeAllowedResizeSizesArgs({
  /// Name of the Azure Machine Learning compute.
  required final pulumi.Input<String> computeName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of Azure Machine Learning workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeName': computeName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeName: pulumi.decodeInput(map['computeName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}

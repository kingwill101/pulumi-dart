// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_agricultureplatform_list_agri_service_available_solutions_args_doc}
/// Arguments for listAgriServiceAvailableSolutions.
/// {@endtemplate}
/// {@macro pulumi_agricultureplatform_list_agri_service_available_solutions_args_doc}
class const ListAgriServiceAvailableSolutionsArgs({
  /// The name of the AgriService resource.
  required final pulumi.Input<String> agriServiceResourceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agriServiceResourceName': agriServiceResourceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agriServiceResourceName: pulumi.decodeInput(
        map['agriServiceResourceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

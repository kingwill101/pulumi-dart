// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_billingbenefits_get_free_service_args_doc}
/// Arguments for getFreeService.
/// {@endtemplate}
/// {@macro pulumi_billingbenefits_get_free_service_args_doc}
class const GetFreeServiceArgs({
  /// Name of the free service
  required final pulumi.Input<String> freeServiceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'freeServiceName': freeServiceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      freeServiceName: pulumi.decodeInput(
        map['freeServiceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

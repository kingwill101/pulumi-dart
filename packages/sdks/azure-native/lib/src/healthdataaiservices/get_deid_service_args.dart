// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_healthdataaiservices_get_deid_service_args_doc}
/// Arguments for getDeidService.
/// {@endtemplate}
/// {@macro pulumi_healthdataaiservices_get_deid_service_args_doc}
class const GetDeidServiceArgs({
  /// The name of the deid service
  required final pulumi.Input<String> deidServiceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deidServiceName': deidServiceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deidServiceName: pulumi.decodeInput(
        map['deidServiceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_healthcare_get_service_get_service_args_doc}
/// Arguments for getService.
/// {@endtemplate}
/// {@macro pulumi_healthcare_get_service_get_service_args_doc}
class const GetServiceArgs({
  /// The Azure Region where the Service is located.
  required final pulumi.Input<String> location,

  /// Specifies the name of the Healthcare Service.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group in which the Healthcare Service exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

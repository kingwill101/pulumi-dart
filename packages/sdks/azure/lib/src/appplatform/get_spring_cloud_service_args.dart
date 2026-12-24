// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_get_spring_cloud_service_get_spring_cloud_service_args_doc}
/// Arguments for getSpringCloudService.
/// {@endtemplate}
/// {@macro pulumi_appplatform_get_spring_cloud_service_get_spring_cloud_service_args_doc}
class const GetSpringCloudServiceArgs({
  /// Specifies The name of the Spring Cloud Service resource.
  required final pulumi.Input<String> name,

  /// Specifies the name of the Resource Group where the Spring Cloud Service exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

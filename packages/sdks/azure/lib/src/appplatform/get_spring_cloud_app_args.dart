// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_get_spring_cloud_app_get_spring_cloud_app_args_doc}
/// Arguments for getSpringCloudApp.
/// {@endtemplate}
/// {@macro pulumi_appplatform_get_spring_cloud_app_get_spring_cloud_app_args_doc}
class const GetSpringCloudAppArgs({
  /// The name of the Spring Cloud Application.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Spring Cloud Application exists.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Spring Cloud Service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}

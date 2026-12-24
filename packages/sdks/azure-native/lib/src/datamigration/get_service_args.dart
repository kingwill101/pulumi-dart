// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datamigration_get_service_args_doc}
/// Arguments for getService.
/// {@endtemplate}
/// {@macro pulumi_datamigration_get_service_args_doc}
class const GetServiceArgs({
  /// Name of the resource group
  required final pulumi.Input<String> groupName,

  /// Name of the service
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupName': groupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}

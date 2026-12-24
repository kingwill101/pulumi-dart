// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurearcdata_get_postgres_instance_args_doc}
/// Arguments for getPostgresInstance.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_get_postgres_instance_args_doc}
class const GetPostgresInstanceArgs({
  /// Name of Postgres Instance
  required final pulumi.Input<String> postgresInstanceName,

  /// The name of the Azure resource group
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postgresInstanceName': postgresInstanceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postgresInstanceName: pulumi.decodeInput(
        map['postgresInstanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

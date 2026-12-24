// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oracle_get_db_servers_get_db_servers_args_doc}
/// Arguments for getDbServers.
/// {@endtemplate}
/// {@macro pulumi_oracle_get_db_servers_get_db_servers_args_doc}
class const GetDbServersArgs({
  /// The name of the Cloud Exadata Infrastructure.
  required final pulumi.Input<String> cloudExadataInfrastructureName,

  /// The name of the Resource Group where the DB Server exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudExadataInfrastructureName': cloudExadataInfrastructureName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudExadataInfrastructureName: pulumi.decodeInput(
        map['cloudExadataInfrastructureName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

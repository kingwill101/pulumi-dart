// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_active_directory_app_response.dart';
import 'mi_sql_connection_info_response.dart';

/// Input for the task that validates connection to Azure SQL Database Managed Instance online scenario.
class const ConnectToTargetSqlMISyncTaskInputResponse({
  /// Azure Active Directory Application the DMS (classic) instance will use to connect to the target instance of Azure SQL Database Managed Instance and the Azure Storage Account
  required final pulumi.Input<AzureActiveDirectoryAppResponse> azureApp,

  /// Connection information for Azure SQL Database Managed Instance
  required final pulumi.Input<MiSqlConnectionInfoResponse> targetConnectionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApp':
          pulumi.Input.mapInputValue<
            AzureActiveDirectoryAppResponse,
            Map<String, dynamic>
          >(azureApp, (value) => value.toMap()),
      'targetConnectionInfo':
          pulumi.Input.mapInputValue<
            MiSqlConnectionInfoResponse,
            Map<String, dynamic>
          >(targetConnectionInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApp: pulumi.decodeObjectInput(
        map['azureApp'],
        AzureActiveDirectoryAppResponse.fromMap,
      ),
      targetConnectionInfo: pulumi.decodeObjectInput(
        map['targetConnectionInfo'],
        MiSqlConnectionInfoResponse.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_execute_status.dart';

/// {@template pulumi_sql_server_advisor_args_doc}
/// The set of arguments for ServerAdvisor.
/// {@endtemplate}
/// {@macro pulumi_sql_server_advisor_args_doc}
class const ServerAdvisorArgs({
  /// The name of the Server Advisor.
  final pulumi.Input<String?>? advisorName,

  /// Gets the auto-execute status (whether to let the system execute the recommendations) of this advisor. Possible values are 'Enabled' and 'Disabled'
  required final pulumi.Input<AutoExecuteStatus> autoExecuteStatus,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advisorName': ?advisorName,
      'autoExecuteStatus':
          pulumi.Input.mapInputValue<AutoExecuteStatus, String>(
            autoExecuteStatus,
            (value) => value.wireValue,
          ),
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advisorName: pulumi.decodeOptionalInput(
        map['advisorName'],
        pulumi.decodeString,
      ),
      autoExecuteStatus: pulumi.decodeEnumInput(
        map['autoExecuteStatus'],
        AutoExecuteStatus.fromValue,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
    );
  }
}

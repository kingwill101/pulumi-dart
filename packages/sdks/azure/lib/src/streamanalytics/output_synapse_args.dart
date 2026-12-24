// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_streamanalytics_output_synapse_output_synapse_args_doc}
/// The set of arguments for OutputSynapse.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_output_synapse_output_synapse_args_doc}
class const OutputSynapseArgs({
  /// The name of the Azure SQL database. Changing this forces a new resource to be created.
  required final pulumi.Input<String> database,

  /// The name of the Stream Output. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The password that will be used to connect to the Azure SQL database.
  required final pulumi.Input<String> password,

  /// The name of the Resource Group where the Stream Analytics Job exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the SQL server containing the Azure SQL database. Changing this forces a new resource to be created.
  required final pulumi.Input<String> server,

  /// The name of the Stream Analytics Job. Changing this forces a new resource to be created.
  required final pulumi.Input<String> streamAnalyticsJobName,

  /// The name of the table in the Azure SQL database. Changing this forces a new resource to be created.
  required final pulumi.Input<String> table,

  /// The user name that will be used to connect to the Azure SQL database. Changing this forces a new resource to be created.
  required final pulumi.Input<String> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'name': ?name,
      'password': password,
      'resourceGroupName': resourceGroupName,
      'server': server,
      'streamAnalyticsJobName': streamAnalyticsJobName,
      'table': table,
      'user': user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
      streamAnalyticsJobName: pulumi.decodeInput(
        map['streamAnalyticsJobName'],
        pulumi.decodeString,
      ),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
      user: pulumi.decodeInput(map['user'], pulumi.decodeString),
    );
  }
}

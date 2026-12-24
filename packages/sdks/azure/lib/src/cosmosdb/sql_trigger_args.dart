// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_sql_trigger_sql_trigger_args_doc}
/// The set of arguments for SqlTrigger.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_sql_trigger_sql_trigger_args_doc}
class const SqlTriggerArgs({
  /// Body of the Trigger.
  required final pulumi.Input<String> body,

  /// The id of the Cosmos DB SQL Container to create the SQL Trigger within. Changing this forces a new SQL Trigger to be created.
  required final pulumi.Input<String> containerId,

  /// The name which should be used for this SQL Trigger. Changing this forces a new SQL Trigger to be created.
  final pulumi.Input<String?>? name,

  /// The operation the trigger is associated with. Possible values are `All`, `Create`, `Update`, `Delete` and `Replace`.
  required final pulumi.Input<String> operation,

  /// Type of the Trigger. Possible values are `Pre` and `Post`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body': body,
      'containerId': containerId,
      'name': ?name,
      'operation': operation,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeInput(map['body'], pulumi.decodeString),
      containerId: pulumi.decodeInput(map['containerId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      operation: pulumi.decodeInput(map['operation'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

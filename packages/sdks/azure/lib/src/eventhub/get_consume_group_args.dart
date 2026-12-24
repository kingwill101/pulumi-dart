// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventhub_get_consume_group_get_consume_group_args_doc}
/// Arguments for getConsumeGroup.
/// {@endtemplate}
/// {@macro pulumi_eventhub_get_consume_group_get_consume_group_args_doc}
class const GetConsumeGroupArgs({
  /// Specifies the name of the EventHub.
  required final pulumi.Input<String> eventhubName,

  /// Specifies the name of the EventHub Consumer Group resource.
  required final pulumi.Input<String> name,

  /// Specifies the name of the grandparent EventHub Namespace.
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group in which the EventHub Consumer Group's grandparent Namespace exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventhubName': eventhubName,
      'name': name,
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventhubName: pulumi.decodeInput(
        map['eventhubName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

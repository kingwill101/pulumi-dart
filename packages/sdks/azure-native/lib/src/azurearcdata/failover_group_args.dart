// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'failover_group_properties.dart';

/// {@template pulumi_azurearcdata_failover_group_args_doc}
/// The set of arguments for FailoverGroup.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_failover_group_args_doc}
class const FailoverGroupArgs({
  /// The name of the Failover Group
  final pulumi.Input<String?>? failoverGroupName,

  /// null
  required final pulumi.Input<FailoverGroupProperties> properties,

  /// The name of the Azure resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Name of SQL Managed Instance
  required final pulumi.Input<String> sqlManagedInstanceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failoverGroupName': ?failoverGroupName,
      'properties':
          pulumi.Input.mapInputValue<
            FailoverGroupProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sqlManagedInstanceName': sqlManagedInstanceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failoverGroupName: pulumi.decodeOptionalInput(
        map['failoverGroupName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        FailoverGroupProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlManagedInstanceName: pulumi.decodeInput(
        map['sqlManagedInstanceName'],
        pulumi.decodeString,
      ),
    );
  }
}

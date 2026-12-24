// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity.dart';

/// {@template pulumi_azureresiliencemanagement_drill_args_doc}
/// The set of arguments for Drill.
/// {@endtemplate}
/// {@macro pulumi_azureresiliencemanagement_drill_args_doc}
class const DrillArgs({
  /// The name of the Drill
  final pulumi.Input<String?>? drillName,

  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The resource-specific properties for this resource.
  final pulumi.Input<dynamic>? properties,

  /// The name of the service group.
  required final pulumi.Input<String> serviceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'drillName': ?drillName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'properties': ?properties,
      'serviceGroupName': serviceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      drillName: pulumi.decodeOptionalInput(
        map['drillName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      serviceGroupName: pulumi.decodeInput(
        map['serviceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

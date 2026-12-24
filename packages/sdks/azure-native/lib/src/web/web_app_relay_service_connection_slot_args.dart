// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_web_app_relay_service_connection_slot_args_doc}
/// The set of arguments for WebAppRelayServiceConnectionSlot.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_relay_service_connection_slot_args_doc}
class const WebAppRelayServiceConnectionSlotArgs({
  final pulumi.Input<String?>? biztalkUri,
  final pulumi.Input<String?>? entityConnectionString,
  final pulumi.Input<String?>? entityName,
  final pulumi.Input<String?>? hostname,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the app.
  required final pulumi.Input<String> name,
  final pulumi.Input<int?>? port,
  final pulumi.Input<String?>? resourceConnectionString,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
  final pulumi.Input<String?>? resourceType,

  /// Name of the deployment slot. If a slot is not specified, the API will get a hybrid connection for the production slot.
  required final pulumi.Input<String> slot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'biztalkUri': ?biztalkUri,
      'entityConnectionString': ?entityConnectionString,
      'entityName': ?entityName,
      'hostname': ?hostname,
      'kind': ?kind,
      'name': name,
      'port': ?port,
      'resourceConnectionString': ?resourceConnectionString,
      'resourceGroupName': resourceGroupName,
      'resourceType': ?resourceType,
      'slot': slot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      biztalkUri: pulumi.decodeOptionalInput(
        map['biztalkUri'],
        pulumi.decodeString,
      ),
      entityConnectionString: pulumi.decodeOptionalInput(
        map['entityConnectionString'],
        pulumi.decodeString,
      ),
      entityName: pulumi.decodeOptionalInput(
        map['entityName'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      resourceConnectionString: pulumi.decodeOptionalInput(
        map['resourceConnectionString'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
    );
  }
}

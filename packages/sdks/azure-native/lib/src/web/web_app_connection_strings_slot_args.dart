// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conn_string_value_type_pair.dart';

/// {@template pulumi_web_web_app_connection_strings_slot_args_doc}
/// The set of arguments for WebAppConnectionStringsSlot.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_connection_strings_slot_args_doc}
class const WebAppConnectionStringsSlotArgs({
  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the app.
  required final pulumi.Input<String> name,

  /// Connection strings.
  final pulumi.Input<Map<String, ConnStringValueTypePair>?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the deployment slot. By default, this API returns the production slot.
  required final pulumi.Input<String> slot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?kind,
      'name': name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ConnStringValueTypePair>,
            Map<String, Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ConnStringValueTypePair,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'slot': slot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) =>
            pulumi.decodeObjectMap(value, ConnStringValueTypePair.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
    );
  }
}

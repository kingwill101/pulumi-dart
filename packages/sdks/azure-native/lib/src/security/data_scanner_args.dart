// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_assigned_service_identity.dart';

/// {@template pulumi_security_data_scanner_args_doc}
/// The set of arguments for DataScanner.
/// {@endtemplate}
/// {@macro pulumi_security_data_scanner_args_doc}
class const DataScannerArgs({
  /// The managed service identities assigned to this resource.
  final pulumi.Input<SystemAssignedServiceIdentity?>? identity,

  /// Data scanner resource properties.
  final pulumi.Input<dynamic>? properties,

  /// The name of the data scanner.
  final pulumi.Input<String?>? scannerName,

  /// The scope of the data scanner. Valid scopes are a subscription (format: 'subscriptions/{subscriptionId}') or a resource group (format: 'subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}').
  required final pulumi.Input<String> scopeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            SystemAssignedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'properties': ?properties,
      'scannerName': ?scannerName,
      'scopeId': scopeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        SystemAssignedServiceIdentity.fromMap,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      scannerName: pulumi.decodeOptionalInput(
        map['scannerName'],
        pulumi.decodeString,
      ),
      scopeId: pulumi.decodeInput(map['scopeId'], pulumi.decodeString),
    );
  }
}

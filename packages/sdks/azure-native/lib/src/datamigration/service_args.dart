// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_sku.dart';

/// {@template pulumi_datamigration_service_args_doc}
/// The set of arguments for Service.
/// {@endtemplate}
/// {@macro pulumi_datamigration_service_args_doc}
class const ServiceArgs({
  /// The time delay before the service is auto-stopped when idle.
  final pulumi.Input<String?>? autoStopDelay,

  /// Whether service resources should be deleted when stopped. (Turned on by default)
  final pulumi.Input<bool?>? deleteResourcesOnStop,

  /// Name of the resource group
  required final pulumi.Input<String> groupName,

  /// The resource kind. Only 'vm' (the default) is supported.
  final pulumi.Input<String?>? kind,
  final pulumi.Input<String?>? location,

  /// The public key of the service, used to encrypt secrets sent to the service
  final pulumi.Input<String?>? publicKey,

  /// Name of the service
  final pulumi.Input<String?>? serviceName,

  /// Service SKU
  final pulumi.Input<ServiceSku?>? sku,
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the Microsoft.Network/networkInterfaces resource which the service have
  final pulumi.Input<String?>? virtualNicId,

  /// The ID of the Microsoft.Network/virtualNetworks/subnets resource to which the service should be joined
  final pulumi.Input<String?>? virtualSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoStopDelay': ?autoStopDelay,
      'deleteResourcesOnStop': ?deleteResourcesOnStop,
      'groupName': groupName,
      'kind': ?kind,
      'location': ?location,
      'publicKey': ?publicKey,
      'serviceName': ?serviceName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<ServiceSku, Map<String, dynamic>>(
            sku,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'virtualNicId': ?virtualNicId,
      'virtualSubnetId': ?virtualSubnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoStopDelay: pulumi.decodeOptionalInput(
        map['autoStopDelay'],
        pulumi.decodeString,
      ),
      deleteResourcesOnStop: pulumi.decodeOptionalInput(
        map['deleteResourcesOnStop'],
        pulumi.decodeBool,
      ),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      publicKey: pulumi.decodeOptionalInput(
        map['publicKey'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], ServiceSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNicId: pulumi.decodeOptionalInput(
        map['virtualNicId'],
        pulumi.decodeString,
      ),
      virtualSubnetId: pulumi.decodeOptionalInput(
        map['virtualSubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'peering_service_sku.dart';

/// {@template pulumi_peering_peering_service_args_doc}
/// The set of arguments for PeeringService.
/// {@endtemplate}
/// {@macro pulumi_peering_peering_service_args_doc}
class const PeeringServiceArgs({
  /// The location of the resource.
  final pulumi.Input<String?>? location,

  /// The location (state/province) of the customer.
  final pulumi.Input<String?>? peeringServiceLocation,

  /// The name of the peering service.
  final pulumi.Input<String?>? peeringServiceName,

  /// The name of the service provider.
  final pulumi.Input<String?>? peeringServiceProvider,

  /// The backup peering (Microsoft/service provider) location to be used for customer traffic.
  final pulumi.Input<String?>? providerBackupPeeringLocation,

  /// The primary peering (Microsoft/service provider) location to be used for customer traffic.
  final pulumi.Input<String?>? providerPrimaryPeeringLocation,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU that defines the type of the peering service.
  final pulumi.Input<PeeringServiceSku?>? sku,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'peeringServiceLocation': ?peeringServiceLocation,
      'peeringServiceName': ?peeringServiceName,
      'peeringServiceProvider': ?peeringServiceProvider,
      'providerBackupPeeringLocation': ?providerBackupPeeringLocation,
      'providerPrimaryPeeringLocation': ?providerPrimaryPeeringLocation,
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            PeeringServiceSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      peeringServiceLocation: pulumi.decodeOptionalInput(
        map['peeringServiceLocation'],
        pulumi.decodeString,
      ),
      peeringServiceName: pulumi.decodeOptionalInput(
        map['peeringServiceName'],
        pulumi.decodeString,
      ),
      peeringServiceProvider: pulumi.decodeOptionalInput(
        map['peeringServiceProvider'],
        pulumi.decodeString,
      ),
      providerBackupPeeringLocation: pulumi.decodeOptionalInput(
        map['providerBackupPeeringLocation'],
        pulumi.decodeString,
      ),
      providerPrimaryPeeringLocation: pulumi.decodeOptionalInput(
        map['providerPrimaryPeeringLocation'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        PeeringServiceSku.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_windowsiot_service_args_doc}
/// The set of arguments for Service.
/// {@endtemplate}
/// {@macro pulumi_windowsiot_service_args_doc}
class const ServiceArgs({
  /// Windows IoT Device Service OEM AAD domain
  final pulumi.Input<String?>? adminDomainName,

  /// Windows IoT Device Service ODM AAD domain
  final pulumi.Input<String?>? billingDomainName,

  /// The name of the Windows IoT Device Service.
  final pulumi.Input<String?>? deviceName,

  /// The Azure Region where the resource lives
  final pulumi.Input<String?>? location,

  /// Windows IoT Device Service notes.
  final pulumi.Input<String?>? notes,

  /// Windows IoT Device Service device allocation,
  final pulumi.Input<double?>? quantity,

  /// The name of the resource group that contains the Windows IoT Device Service.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminDomainName': ?adminDomainName,
      'billingDomainName': ?billingDomainName,
      'deviceName': ?deviceName,
      'location': ?location,
      'notes': ?notes,
      'quantity': ?quantity,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminDomainName: pulumi.decodeOptionalInput(
        map['adminDomainName'],
        pulumi.decodeString,
      ),
      billingDomainName: pulumi.decodeOptionalInput(
        map['billingDomainName'],
        pulumi.decodeString,
      ),
      deviceName: pulumi.decodeOptionalInput(
        map['deviceName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      quantity: pulumi.decodeOptionalInput(
        map['quantity'],
        pulumi.decodeNumber,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

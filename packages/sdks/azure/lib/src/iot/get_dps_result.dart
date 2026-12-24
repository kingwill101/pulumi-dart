// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDps.
class const GetDpsResult({
  /// The allocation policy of the IoT Device Provisioning Service.
  final String? allocationPolicy,

  /// The device endpoint of the IoT Device Provisioning Service.
  final String? deviceProvisioningHostName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The unique identifier of the IoT Device Provisioning Service.
  final String? idScope,

  /// Specifies the supported Azure location where the IoT Device Provisioning Service exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// The service endpoint of the IoT Device Provisioning Service.
  final String? serviceOperationsHostName,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationPolicy': ?allocationPolicy,
      'deviceProvisioningHostName': ?deviceProvisioningHostName,
      'id': ?id,
      'idScope': ?idScope,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'serviceOperationsHostName': ?serviceOperationsHostName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationPolicy: pulumi.decodeOptional(
        map['allocationPolicy'],
        pulumi.decodeString,
      ),
      deviceProvisioningHostName: pulumi.decodeOptional(
        map['deviceProvisioningHostName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      idScope: pulumi.decodeOptional(map['idScope'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceOperationsHostName: pulumi.decodeOptional(
        map['serviceOperationsHostName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

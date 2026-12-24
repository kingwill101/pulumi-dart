// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vmwarecloudsimple_dedicated_cloud_service_args_doc}
/// The set of arguments for DedicatedCloudService.
/// {@endtemplate}
/// {@macro pulumi_vmwarecloudsimple_dedicated_cloud_service_args_doc}
class const DedicatedCloudServiceArgs({
  /// dedicated cloud Service name
  final pulumi.Input<String?>? dedicatedCloudServiceName,

  /// gateway Subnet for the account. It will collect the subnet address and always treat it as /28
  required final pulumi.Input<String> gatewaySubnet,

  /// Azure region
  final pulumi.Input<String?>? location,

  /// The name of the resource group
  required final pulumi.Input<String> resourceGroupName,

  /// The list of tags
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dedicatedCloudServiceName': ?dedicatedCloudServiceName,
      'gatewaySubnet': gatewaySubnet,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dedicatedCloudServiceName: pulumi.decodeOptionalInput(
        map['dedicatedCloudServiceName'],
        pulumi.decodeString,
      ),
      gatewaySubnet: pulumi.decodeInput(
        map['gatewaySubnet'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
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

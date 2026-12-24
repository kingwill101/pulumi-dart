// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'controller_details.dart';
import 'subnet_details.dart';

/// {@template pulumi_delegatednetwork_delegated_subnet_service_details_args_doc}
/// The set of arguments for DelegatedSubnetServiceDetails.
/// {@endtemplate}
/// {@macro pulumi_delegatednetwork_delegated_subnet_service_details_args_doc}
class const DelegatedSubnetServiceDetailsArgs({
  /// Defines prefix size of CIDR blocks allocated to nodes in VnetBlock Mode.
  /// Delegated subnet's prefix size should be smaller than this by a minimum of 3.
  final pulumi.Input<int?>? allocationBlockPrefixSize,

  /// Properties of the controller.
  final pulumi.Input<ControllerDetails?>? controllerDetails,

  /// Location of the resource.
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the resource. It must be a minimum of 3 characters, and a maximum of 63.
  final pulumi.Input<String?>? resourceName,

  /// subnet details
  final pulumi.Input<SubnetDetails?>? subnetDetails,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationBlockPrefixSize': ?allocationBlockPrefixSize,
      'controllerDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ControllerDetails,
            Map<String, dynamic>
          >(controllerDetails, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'subnetDetails':
          ?pulumi.Input.mapOptionalInputValue<
            SubnetDetails,
            Map<String, dynamic>
          >(subnetDetails, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationBlockPrefixSize: pulumi.decodeOptionalInput(
        map['allocationBlockPrefixSize'],
        pulumi.decodeInt,
      ),
      controllerDetails: pulumi.decodeOptionalObjectInput(
        map['controllerDetails'],
        ControllerDetails.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      subnetDetails: pulumi.decodeOptionalObjectInput(
        map['subnetDetails'],
        SubnetDetails.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

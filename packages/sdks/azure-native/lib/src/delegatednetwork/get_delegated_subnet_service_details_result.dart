// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'controller_details_response.dart';
import 'subnet_details_response.dart';

/// Result data returned by getDelegatedSubnetServiceDetails.
class const GetDelegatedSubnetServiceDetailsResult({
  /// Defines prefix size of CIDR blocks allocated to nodes in VnetBlock Mode.
  /// Delegated subnet's prefix size should be smaller than this by a minimum of 3.
  final int? allocationBlockPrefixSize,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Properties of the controller.
  final ControllerDetailsResponse? controllerDetails,

  /// An identifier that represents the resource.
  final String? id,

  /// Location of the resource.
  final String? location,

  /// The name of the resource.
  final String? name,

  /// The current state of dnc delegated subnet resource.
  final String? provisioningState,

  /// Resource guid.
  final String? resourceGuid,

  /// subnet details
  final SubnetDetailsResponse? subnetDetails,

  /// The resource tags.
  final Map<String, String>? tags,

  /// The type of resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationBlockPrefixSize': ?allocationBlockPrefixSize,
      'azureApiVersion': ?azureApiVersion,
      'controllerDetails': ?controllerDetails?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'subnetDetails': ?subnetDetails?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationBlockPrefixSize: pulumi.decodeOptional(
        map['allocationBlockPrefixSize'],
        pulumi.decodeInt,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      controllerDetails: pulumi.decodeNullableObject(
        map['controllerDetails'],
        ControllerDetailsResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      subnetDetails: pulumi.decodeNullableObject(
        map['subnetDetails'],
        SubnetDetailsResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

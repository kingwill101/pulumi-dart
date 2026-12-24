// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ec2_key_pair_properties.dart';

/// {@template pulumi_awsconnector_ec2_key_pair_args_doc}
/// The set of arguments for Ec2KeyPair.
/// {@endtemplate}
/// {@macro pulumi_awsconnector_ec2_key_pair_args_doc}
class const Ec2KeyPairArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of Ec2KeyPair
  final pulumi.Input<String?>? name,

  /// The resource-specific properties for this resource.
  final pulumi.Input<Ec2KeyPairProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'name': ?name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            Ec2KeyPairProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        Ec2KeyPairProperties.fromMap,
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

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_cloud_profile.dart';

/// {@template pulumi_hybridconnectivity_public_cloud_connector_args_doc}
/// The set of arguments for PublicCloudConnector.
/// {@endtemplate}
/// {@macro pulumi_hybridconnectivity_public_cloud_connector_args_doc}
class const PublicCloudConnectorArgs({
  /// Cloud profile for AWS.
  required final pulumi.Input<AwsCloudProfile> awsCloudProfile,

  /// Host cloud the public cloud connector.
  required final pulumi.Input<dynamic> hostType,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Represent public cloud connectors resource.
  final pulumi.Input<String?>? publicCloudConnector,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsCloudProfile':
          pulumi.Input.mapInputValue<AwsCloudProfile, Map<String, dynamic>>(
            awsCloudProfile,
            (value) => value.toMap(),
          ),
      'hostType': hostType,
      'location': ?location,
      'publicCloudConnector': ?publicCloudConnector,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsCloudProfile: pulumi.decodeObjectInput(
        map['awsCloudProfile'],
        AwsCloudProfile.fromMap,
      ),
      hostType: pulumi.decodeInput(map['hostType'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      publicCloudConnector: pulumi.decodeOptionalInput(
        map['publicCloudConnector'],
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

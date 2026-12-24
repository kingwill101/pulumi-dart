// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'add_on_response.dart';
import 'hardware_response.dart';
import 'location_response.dart';
import 'networking_response.dart';
import 'state_response.dart';
import 'tag_response.dart';

/// Definition of awsLightsailInstance
class const AwsLightsailInstancePropertiesResponse({
  /// An array of objects representing the add-ons to enable for the new instance.
  final pulumi.Input<List<AddOnResponse>?>? addOns,

  /// The Availability Zone in which to create your instance. Use the following format: us-east-2a (case sensitive). Be sure to add the include Availability Zones parameter to your request.
  final pulumi.Input<String?>? availabilityZone,

  /// The ID for a virtual private server image (e.g., app_wordpress_4_4 or app_lamp_7_0 ). Use the get blueprints operation to return a list of available images (or blueprints ).
  final pulumi.Input<String?>? blueprintId,

  /// The bundle of specification information for your virtual private server (or instance ), including the pricing plan (e.g., micro_1_0 ).
  final pulumi.Input<String?>? bundleId,

  /// Hardware of the Instance.
  final pulumi.Input<HardwareResponse?>? hardware,

  /// Property instanceArn
  final pulumi.Input<String?>? instanceArn,

  /// The names to use for your new Lightsail instance.
  final pulumi.Input<String?>? instanceName,

  /// Is the IP Address of the Instance is the static IP
  final pulumi.Input<bool?>? isStaticIp,

  /// The name of your key pair.
  final pulumi.Input<String?>? keyPairName,

  /// Location of a resource.
  final pulumi.Input<LocationResponse?>? location,

  /// Networking of the Instance.
  final pulumi.Input<NetworkingResponse?>? networking,

  /// Private IP Address of the Instance
  final pulumi.Input<String?>? privateIpAddress,

  /// Public IP Address of the Instance
  final pulumi.Input<String?>? publicIpAddress,

  /// Resource type of Lightsail instance.
  final pulumi.Input<String?>? resourceType,

  /// SSH Key Name of the  Lightsail instance.
  final pulumi.Input<String?>? sshKeyName,

  /// Current State of the Instance.
  final pulumi.Input<StateResponse?>? state,

  /// Support code to help identify any issues
  final pulumi.Input<String?>? supportCode,

  /// An array of key-value pairs to apply to this resource.
  final pulumi.Input<List<TagResponse>?>? tags,

  /// A launch script you can create that configures a server with additional user data. For example, you might want to run apt-get -y update.
  final pulumi.Input<String?>? userData,

  /// Username of the  Lightsail instance.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addOns':
          ?pulumi.Input.mapOptionalInputValue<
            List<AddOnResponse>,
            List<Map<String, dynamic>>
          >(
            addOns,
            (value) =>
                pulumi.Input.encodeList<AddOnResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'availabilityZone': ?availabilityZone,
      'blueprintId': ?blueprintId,
      'bundleId': ?bundleId,
      'hardware':
          ?pulumi.Input.mapOptionalInputValue<
            HardwareResponse,
            Map<String, dynamic>
          >(hardware, (value) => value.toMap()),
      'instanceArn': ?instanceArn,
      'instanceName': ?instanceName,
      'isStaticIp': ?isStaticIp,
      'keyPairName': ?keyPairName,
      'location':
          ?pulumi.Input.mapOptionalInputValue<
            LocationResponse,
            Map<String, dynamic>
          >(location, (value) => value.toMap()),
      'networking':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkingResponse,
            Map<String, dynamic>
          >(networking, (value) => value.toMap()),
      'privateIpAddress': ?privateIpAddress,
      'publicIpAddress': ?publicIpAddress,
      'resourceType': ?resourceType,
      'sshKeyName': ?sshKeyName,
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            StateResponse,
            Map<String, dynamic>
          >(state, (value) => value.toMap()),
      'supportCode': ?supportCode,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'userData': ?userData,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addOns: pulumi.decodeOptionalInput(
        map['addOns'],
        (value) => pulumi.decodeObjectList(value, AddOnResponse.fromMap),
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      blueprintId: pulumi.decodeOptionalInput(
        map['blueprintId'],
        pulumi.decodeString,
      ),
      bundleId: pulumi.decodeOptionalInput(
        map['bundleId'],
        pulumi.decodeString,
      ),
      hardware: pulumi.decodeOptionalObjectInput(
        map['hardware'],
        HardwareResponse.fromMap,
      ),
      instanceArn: pulumi.decodeOptionalInput(
        map['instanceArn'],
        pulumi.decodeString,
      ),
      instanceName: pulumi.decodeOptionalInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      isStaticIp: pulumi.decodeOptionalInput(
        map['isStaticIp'],
        pulumi.decodeBool,
      ),
      keyPairName: pulumi.decodeOptionalInput(
        map['keyPairName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalObjectInput(
        map['location'],
        LocationResponse.fromMap,
      ),
      networking: pulumi.decodeOptionalObjectInput(
        map['networking'],
        NetworkingResponse.fromMap,
      ),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddress: pulumi.decodeOptionalInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      sshKeyName: pulumi.decodeOptionalInput(
        map['sshKeyName'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalObjectInput(
        map['state'],
        StateResponse.fromMap,
      ),
      supportCode: pulumi.decodeOptionalInput(
        map['supportCode'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      userData: pulumi.decodeOptionalInput(
        map['userData'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}

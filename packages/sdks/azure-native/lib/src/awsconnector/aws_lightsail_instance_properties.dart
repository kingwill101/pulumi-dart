// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'add_on.dart';
import 'hardware.dart';
import 'location.dart';
import 'networking.dart';
import 'state.dart';
import 'tag.dart';

/// Definition of awsLightsailInstance
class const AwsLightsailInstanceProperties({
  /// An array of objects representing the add-ons to enable for the new instance.
  final pulumi.Input<List<AddOn>?>? addOns,

  /// The Availability Zone in which to create your instance. Use the following format: us-east-2a (case sensitive). Be sure to add the include Availability Zones parameter to your request.
  final pulumi.Input<String?>? availabilityZone,

  /// The ID for a virtual private server image (e.g., app_wordpress_4_4 or app_lamp_7_0 ). Use the get blueprints operation to return a list of available images (or blueprints ).
  final pulumi.Input<String?>? blueprintId,

  /// The bundle of specification information for your virtual private server (or instance ), including the pricing plan (e.g., micro_1_0 ).
  final pulumi.Input<String?>? bundleId,

  /// Hardware of the Instance.
  final pulumi.Input<Hardware?>? hardware,

  /// Property instanceArn
  final pulumi.Input<String?>? instanceArn,

  /// The names to use for your new Lightsail instance.
  final pulumi.Input<String?>? instanceName,

  /// Is the IP Address of the Instance is the static IP
  final pulumi.Input<bool?>? isStaticIp,

  /// The name of your key pair.
  final pulumi.Input<String?>? keyPairName,

  /// Location of a resource.
  final pulumi.Input<Location?>? location,

  /// Networking of the Instance.
  final pulumi.Input<Networking?>? networking,

  /// Private IP Address of the Instance
  final pulumi.Input<String?>? privateIpAddress,

  /// Public IP Address of the Instance
  final pulumi.Input<String?>? publicIpAddress,

  /// Resource type of Lightsail instance.
  final pulumi.Input<String?>? resourceType,

  /// SSH Key Name of the  Lightsail instance.
  final pulumi.Input<String?>? sshKeyName,

  /// Current State of the Instance.
  final pulumi.Input<State?>? state,

  /// Support code to help identify any issues
  final pulumi.Input<String?>? supportCode,

  /// An array of key-value pairs to apply to this resource.
  final pulumi.Input<List<Tag>?>? tags,

  /// A launch script you can create that configures a server with additional user data. For example, you might want to run apt-get -y update.
  final pulumi.Input<String?>? userData,

  /// Username of the  Lightsail instance.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addOns':
          ?pulumi.Input.mapOptionalInputValue<
            List<AddOn>,
            List<Map<String, dynamic>>
          >(
            addOns,
            (value) => pulumi.Input.encodeList<AddOn, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'availabilityZone': ?availabilityZone,
      'blueprintId': ?blueprintId,
      'bundleId': ?bundleId,
      'hardware':
          ?pulumi.Input.mapOptionalInputValue<Hardware, Map<String, dynamic>>(
            hardware,
            (value) => value.toMap(),
          ),
      'instanceArn': ?instanceArn,
      'instanceName': ?instanceName,
      'isStaticIp': ?isStaticIp,
      'keyPairName': ?keyPairName,
      'location':
          ?pulumi.Input.mapOptionalInputValue<Location, Map<String, dynamic>>(
            location,
            (value) => value.toMap(),
          ),
      'networking':
          ?pulumi.Input.mapOptionalInputValue<Networking, Map<String, dynamic>>(
            networking,
            (value) => value.toMap(),
          ),
      'privateIpAddress': ?privateIpAddress,
      'publicIpAddress': ?publicIpAddress,
      'resourceType': ?resourceType,
      'sshKeyName': ?sshKeyName,
      'state': ?pulumi.Input.mapOptionalInputValue<State, Map<String, dynamic>>(
        state,
        (value) => value.toMap(),
      ),
      'supportCode': ?supportCode,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<Tag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) => pulumi.Input.encodeList<Tag, Map<String, dynamic>>(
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
        (value) => pulumi.decodeObjectList(value, AddOn.fromMap),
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
        Hardware.fromMap,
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
        Location.fromMap,
      ),
      networking: pulumi.decodeOptionalObjectInput(
        map['networking'],
        Networking.fromMap,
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
      state: pulumi.decodeOptionalObjectInput(map['state'], State.fromMap),
      supportCode: pulumi.decodeOptionalInput(
        map['supportCode'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, Tag.fromMap),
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

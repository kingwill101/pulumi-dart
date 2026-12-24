// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'input_destination.dart';
import 'input_input_device.dart';
import 'input_media_connect_flow.dart';
import 'input_source.dart';
import 'input_vpc.dart';

/// Input properties used for looking up and filtering Input resources.
class const InputState({
  /// ARN of the Input.
  final pulumi.Input<String?>? arn,

  /// Channels attached to Input.
  final pulumi.Input<List<String>?>? attachedChannels,

  /// Destination settings for PUSH type inputs. See `destinations` Block for more details.
  final pulumi.Input<List<InputDestination>?>? destinations,

  /// Input class.
  final pulumi.Input<String?>? inputClass,

  /// Settings for the devices. See `inputDevices` Block for more details.
  final pulumi.Input<List<InputInputDevice>?>? inputDevices,

  /// IDs for all Inputs which are partners of this one.
  final pulumi.Input<List<String>?>? inputPartnerIds,

  /// List of input security groups.
  final pulumi.Input<List<String>?>? inputSecurityGroups,

  /// Source type of the input.
  final pulumi.Input<String?>? inputSourceType,

  /// MediaConnect Flows. See `mediaConnectFlows` Block for more details.
  final pulumi.Input<List<InputMediaConnectFlow>?>? mediaConnectFlows,

  /// Name of the input.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the role this input assumes during and after creation.
  final pulumi.Input<String?>? roleArn,

  /// Source URLs for a PULL-type input. See `sources` Block for more details.
  final pulumi.Input<List<InputSource>?>? sources,

  /// Map of tags to assign to the Input. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Type of input that AWS Elemental MediaLive supports.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? type,

  /// Settings for a private VPC Input. See `vpc` Block for more details.
  final pulumi.Input<InputVpc?>? vpc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'attachedChannels': ?attachedChannels,
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<InputDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<InputDestination, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'inputClass': ?inputClass,
      'inputDevices':
          ?pulumi.Input.mapOptionalInputValue<
            List<InputInputDevice>,
            List<Map<String, dynamic>>
          >(
            inputDevices,
            (value) =>
                pulumi.Input.encodeList<InputInputDevice, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'inputPartnerIds': ?inputPartnerIds,
      'inputSecurityGroups': ?inputSecurityGroups,
      'inputSourceType': ?inputSourceType,
      'mediaConnectFlows':
          ?pulumi.Input.mapOptionalInputValue<
            List<InputMediaConnectFlow>,
            List<Map<String, dynamic>>
          >(
            mediaConnectFlows,
            (value) =>
                pulumi.Input.encodeList<
                  InputMediaConnectFlow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
      'roleArn': ?roleArn,
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<InputSource>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<InputSource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'type': ?type,
      'vpc':
          ?pulumi.Input.mapOptionalInputValue<InputVpc, Map<String, dynamic>>(
            vpc,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      attachedChannels: pulumi.decodeOptionalInput(
        map['attachedChannels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(value, InputDestination.fromMap),
      ),
      inputClass: pulumi.decodeOptionalInput(
        map['inputClass'],
        pulumi.decodeString,
      ),
      inputDevices: pulumi.decodeOptionalInput(
        map['inputDevices'],
        (value) => pulumi.decodeObjectList(value, InputInputDevice.fromMap),
      ),
      inputPartnerIds: pulumi.decodeOptionalInput(
        map['inputPartnerIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inputSecurityGroups: pulumi.decodeOptionalInput(
        map['inputSecurityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inputSourceType: pulumi.decodeOptionalInput(
        map['inputSourceType'],
        pulumi.decodeString,
      ),
      mediaConnectFlows: pulumi.decodeOptionalInput(
        map['mediaConnectFlows'],
        (value) =>
            pulumi.decodeObjectList(value, InputMediaConnectFlow.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(value, InputSource.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      vpc: pulumi.decodeOptionalObjectInput(map['vpc'], InputVpc.fromMap),
    );
  }
}

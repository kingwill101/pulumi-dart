// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_input_destination.dart';
import 'get_input_input_device.dart';
import 'get_input_media_connect_flow.dart';
import 'get_input_source.dart';

/// Result data returned by getInput.
class const GetInputResult({
  /// ARN of the Input.
  final String? arn,

  /// Channels attached to Input.
  final List<String>? attachedChannels,

  /// Destination settings for PUSH type inputs. See `destinations` Block for more details.
  final List<GetInputDestination>? destinations,

  /// ID of the device.
  final String? id,

  /// Input class.
  final String? inputClass,

  /// Settings for the devices. See `inputDevices` Block for more details.
  final List<GetInputInputDevice>? inputDevices,

  /// IDs for all Inputs which are partners of this one.
  final List<String>? inputPartnerIds,

  /// Source type of the input.
  final String? inputSourceType,

  /// MediaConnect Flows. See `mediaConnectFlows` Block for more details.
  final List<GetInputMediaConnectFlow>? mediaConnectFlows,

  /// Name of the input.
  final String? name,
  final String? region,

  /// ARN of the role this input assumes during and after creation.
  final String? roleArn,

  /// List of input security groups.
  final List<String>? securityGroups,

  /// Source URLs for a PULL-type input. See `sources` Block for more details.
  final List<GetInputSource>? sources,

  /// State of the input.
  final String? state,

  /// Map of tags assigned to the Input.
  final Map<String, String>? tags,

  /// Type of the input.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'attachedChannels': ?attachedChannels,
      'destinations': ?switch (destinations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInputDestination, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'inputClass': ?inputClass,
      'inputDevices': ?switch (inputDevices) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInputInputDevice, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'inputPartnerIds': ?inputPartnerIds,
      'inputSourceType': ?inputSourceType,
      'mediaConnectFlows': ?switch (mediaConnectFlows) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInputMediaConnectFlow,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'region': ?region,
      'roleArn': ?roleArn,
      'securityGroups': ?securityGroups,
      'sources': ?switch (sources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInputSource, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'state': ?state,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      attachedChannels: pulumi.decodeOptional(
        map['attachedChannels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinations: pulumi.decodeOptional(
        map['destinations'],
        (value) => pulumi.decodeObjectList(value, GetInputDestination.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inputClass: pulumi.decodeOptional(map['inputClass'], pulumi.decodeString),
      inputDevices: pulumi.decodeOptional(
        map['inputDevices'],
        (value) => pulumi.decodeObjectList(value, GetInputInputDevice.fromMap),
      ),
      inputPartnerIds: pulumi.decodeOptional(
        map['inputPartnerIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inputSourceType: pulumi.decodeOptional(
        map['inputSourceType'],
        pulumi.decodeString,
      ),
      mediaConnectFlows: pulumi.decodeOptional(
        map['mediaConnectFlows'],
        (value) =>
            pulumi.decodeObjectList(value, GetInputMediaConnectFlow.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptional(map['roleArn'], pulumi.decodeString),
      securityGroups: pulumi.decodeOptional(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sources: pulumi.decodeOptional(
        map['sources'],
        (value) => pulumi.decodeObjectList(value, GetInputSource.fromMap),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

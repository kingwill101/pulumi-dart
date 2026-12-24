// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'output_response.dart';
import 'tag_response.dart';

/// Definition of awsCloudFormationStack
class const AwsCloudFormationStackPropertiesResponse({
  /// Property capabilities
  final pulumi.Input<List<String>?>? capabilities,

  /// Property changeSetId
  final pulumi.Input<String?>? changeSetId,

  /// Property creationTime
  final pulumi.Input<String?>? creationTime,

  /// Property description
  final pulumi.Input<String?>? description,

  /// Property disableRollback
  final pulumi.Input<bool?>? disableRollback,

  /// Property enableTerminationProtection
  final pulumi.Input<bool?>? enableTerminationProtection,

  /// Property lastUpdateTime
  final pulumi.Input<String?>? lastUpdateTime,

  /// Property notificationARNs
  final pulumi.Input<List<String>?>? notificationARNs,

  /// Property outputs
  final pulumi.Input<List<OutputResponse>?>? outputs,

  /// Property parameters
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Property parentId
  final pulumi.Input<String?>? parentId,

  /// Property roleARN
  final pulumi.Input<String?>? roleARN,

  /// Property rootId
  final pulumi.Input<String?>? rootId,

  /// Property stackId
  final pulumi.Input<String?>? stackId,

  /// Property stackName
  final pulumi.Input<String?>? stackName,

  /// Property stackPolicyBody
  final pulumi.Input<dynamic>? stackPolicyBody,

  /// Property stackPolicyURL
  final pulumi.Input<String?>? stackPolicyURL,

  /// Property stackStatus
  final pulumi.Input<String?>? stackStatus,

  /// Property stackStatusReason
  final pulumi.Input<String?>? stackStatusReason,

  /// Property tags
  final pulumi.Input<List<TagResponse>?>? tags,

  /// Property templateBody
  final pulumi.Input<dynamic>? templateBody,

  /// Property templateURL
  final pulumi.Input<String?>? templateURL,

  /// Property timeoutInMinutes
  final pulumi.Input<int?>? timeoutInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities': ?capabilities,
      'changeSetId': ?changeSetId,
      'creationTime': ?creationTime,
      'description': ?description,
      'disableRollback': ?disableRollback,
      'enableTerminationProtection': ?enableTerminationProtection,
      'lastUpdateTime': ?lastUpdateTime,
      'notificationARNs': ?notificationARNs,
      'outputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<OutputResponse>,
            List<Map<String, dynamic>>
          >(
            outputs,
            (value) =>
                pulumi.Input.encodeList<OutputResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'parameters': ?parameters,
      'parentId': ?parentId,
      'roleARN': ?roleARN,
      'rootId': ?rootId,
      'stackId': ?stackId,
      'stackName': ?stackName,
      'stackPolicyBody': ?stackPolicyBody,
      'stackPolicyURL': ?stackPolicyURL,
      'stackStatus': ?stackStatus,
      'stackStatusReason': ?stackStatusReason,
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
      'templateBody': ?templateBody,
      'templateURL': ?templateURL,
      'timeoutInMinutes': ?timeoutInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeOptionalInput(
        map['capabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      changeSetId: pulumi.decodeOptionalInput(
        map['changeSetId'],
        pulumi.decodeString,
      ),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disableRollback: pulumi.decodeOptionalInput(
        map['disableRollback'],
        pulumi.decodeBool,
      ),
      enableTerminationProtection: pulumi.decodeOptionalInput(
        map['enableTerminationProtection'],
        pulumi.decodeBool,
      ),
      lastUpdateTime: pulumi.decodeOptionalInput(
        map['lastUpdateTime'],
        pulumi.decodeString,
      ),
      notificationARNs: pulumi.decodeOptionalInput(
        map['notificationARNs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      outputs: pulumi.decodeOptionalInput(
        map['outputs'],
        (value) => pulumi.decodeObjectList(value, OutputResponse.fromMap),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      parentId: pulumi.decodeOptionalInput(
        map['parentId'],
        pulumi.decodeString,
      ),
      roleARN: pulumi.decodeOptionalInput(map['roleARN'], pulumi.decodeString),
      rootId: pulumi.decodeOptionalInput(map['rootId'], pulumi.decodeString),
      stackId: pulumi.decodeOptionalInput(map['stackId'], pulumi.decodeString),
      stackName: pulumi.decodeOptionalInput(
        map['stackName'],
        pulumi.decodeString,
      ),
      stackPolicyBody: pulumi.decodeOptionalInput(
        map['stackPolicyBody'],
        (value) => value,
      ),
      stackPolicyURL: pulumi.decodeOptionalInput(
        map['stackPolicyURL'],
        pulumi.decodeString,
      ),
      stackStatus: pulumi.decodeOptionalInput(
        map['stackStatus'],
        pulumi.decodeString,
      ),
      stackStatusReason: pulumi.decodeOptionalInput(
        map['stackStatusReason'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      templateBody: pulumi.decodeOptionalInput(
        map['templateBody'],
        (value) => value,
      ),
      templateURL: pulumi.decodeOptionalInput(
        map['templateURL'],
        pulumi.decodeString,
      ),
      timeoutInMinutes: pulumi.decodeOptionalInput(
        map['timeoutInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}

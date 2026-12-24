// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Instance resources.
class const InstanceState({
  /// ARN of the instance.
  final pulumi.Input<String?>? arn,

  /// Specifies whether auto resolve best voices is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? autoResolveBestVoicesEnabled,

  /// Specifies whether contact flow logs are enabled. Defaults to `false`.
  final pulumi.Input<bool?>? contactFlowLogsEnabled,

  /// Specifies whether contact lens is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? contactLensEnabled,

  /// When the instance was created.
  final pulumi.Input<String?>? createdTime,

  /// The identifier for the directory if identityManagementType is `EXISTING_DIRECTORY`.
  final pulumi.Input<String?>? directoryId,

  /// Specifies whether early media for outbound calls is enabled . Defaults to `true` if outbound calls is enabled.
  final pulumi.Input<bool?>? earlyMediaEnabled,

  /// Specifies the identity management type attached to the instance. Allowed Values are: `SAML`, `CONNECT_MANAGED`, `EXISTING_DIRECTORY`.
  final pulumi.Input<String?>? identityManagementType,

  /// Specifies whether inbound calls are enabled.
  final pulumi.Input<bool?>? inboundCallsEnabled,

  /// Specifies the name of the instance. Required if `directoryId` not specified.
  final pulumi.Input<String?>? instanceAlias,

  /// Specifies whether multi-party calls/conference is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? multiPartyConferenceEnabled,

  /// Specifies whether outbound calls are enabled.
  final pulumi.Input<bool?>? outboundCallsEnabled,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The service role of the instance.
  final pulumi.Input<String?>? serviceRole,

  /// The state of the instance.
  final pulumi.Input<String?>? status,

  /// Tags to apply to the Instance. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  /// &lt;!-- * `useCustomTtsVoices` - (Optional) Whether use custom tts voices is enabled. Defaults to `false` --&gt;
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'autoResolveBestVoicesEnabled': ?autoResolveBestVoicesEnabled,
      'contactFlowLogsEnabled': ?contactFlowLogsEnabled,
      'contactLensEnabled': ?contactLensEnabled,
      'createdTime': ?createdTime,
      'directoryId': ?directoryId,
      'earlyMediaEnabled': ?earlyMediaEnabled,
      'identityManagementType': ?identityManagementType,
      'inboundCallsEnabled': ?inboundCallsEnabled,
      'instanceAlias': ?instanceAlias,
      'multiPartyConferenceEnabled': ?multiPartyConferenceEnabled,
      'outboundCallsEnabled': ?outboundCallsEnabled,
      'region': ?region,
      'serviceRole': ?serviceRole,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoResolveBestVoicesEnabled: pulumi.decodeOptionalInput(
        map['autoResolveBestVoicesEnabled'],
        pulumi.decodeBool,
      ),
      contactFlowLogsEnabled: pulumi.decodeOptionalInput(
        map['contactFlowLogsEnabled'],
        pulumi.decodeBool,
      ),
      contactLensEnabled: pulumi.decodeOptionalInput(
        map['contactLensEnabled'],
        pulumi.decodeBool,
      ),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      directoryId: pulumi.decodeOptionalInput(
        map['directoryId'],
        pulumi.decodeString,
      ),
      earlyMediaEnabled: pulumi.decodeOptionalInput(
        map['earlyMediaEnabled'],
        pulumi.decodeBool,
      ),
      identityManagementType: pulumi.decodeOptionalInput(
        map['identityManagementType'],
        pulumi.decodeString,
      ),
      inboundCallsEnabled: pulumi.decodeOptionalInput(
        map['inboundCallsEnabled'],
        pulumi.decodeBool,
      ),
      instanceAlias: pulumi.decodeOptionalInput(
        map['instanceAlias'],
        pulumi.decodeString,
      ),
      multiPartyConferenceEnabled: pulumi.decodeOptionalInput(
        map['multiPartyConferenceEnabled'],
        pulumi.decodeBool,
      ),
      outboundCallsEnabled: pulumi.decodeOptionalInput(
        map['outboundCallsEnabled'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceRole: pulumi.decodeOptionalInput(
        map['serviceRole'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

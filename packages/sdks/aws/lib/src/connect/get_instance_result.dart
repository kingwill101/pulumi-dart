// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getInstance.
class const GetInstanceResult({
  /// ARN of the instance.
  final String? arn,
  final bool? autoResolveBestVoicesEnabled,

  /// Whether contact flow logs are enabled.
  final bool? contactFlowLogsEnabled,

  /// Whether contact lens is enabled.
  final bool? contactLensEnabled,

  /// When the instance was created.
  final String? createdTime,

  /// Whether early media for outbound calls is enabled .
  final bool? earlyMediaEnabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Specifies The identity management type attached to the instance.
  final String? identityManagementType,

  /// Whether inbound calls are enabled.
  final bool? inboundCallsEnabled,
  final String? instanceAlias,
  final String? instanceId,

  /// Whether multi-party calls/conference is enabled.
  final bool? multiPartyConferenceEnabled,

  /// Whether outbound calls are enabled.
  final bool? outboundCallsEnabled,
  final String? region,

  /// Service role of the instance.
  final String? serviceRole,

  /// State of the instance.
  final String? status,

  /// A map of tags to assigned to the instance.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'autoResolveBestVoicesEnabled': ?autoResolveBestVoicesEnabled,
      'contactFlowLogsEnabled': ?contactFlowLogsEnabled,
      'contactLensEnabled': ?contactLensEnabled,
      'createdTime': ?createdTime,
      'earlyMediaEnabled': ?earlyMediaEnabled,
      'id': ?id,
      'identityManagementType': ?identityManagementType,
      'inboundCallsEnabled': ?inboundCallsEnabled,
      'instanceAlias': ?instanceAlias,
      'instanceId': ?instanceId,
      'multiPartyConferenceEnabled': ?multiPartyConferenceEnabled,
      'outboundCallsEnabled': ?outboundCallsEnabled,
      'region': ?region,
      'serviceRole': ?serviceRole,
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      autoResolveBestVoicesEnabled: pulumi.decodeOptional(
        map['autoResolveBestVoicesEnabled'],
        pulumi.decodeBool,
      ),
      contactFlowLogsEnabled: pulumi.decodeOptional(
        map['contactFlowLogsEnabled'],
        pulumi.decodeBool,
      ),
      contactLensEnabled: pulumi.decodeOptional(
        map['contactLensEnabled'],
        pulumi.decodeBool,
      ),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      earlyMediaEnabled: pulumi.decodeOptional(
        map['earlyMediaEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityManagementType: pulumi.decodeOptional(
        map['identityManagementType'],
        pulumi.decodeString,
      ),
      inboundCallsEnabled: pulumi.decodeOptional(
        map['inboundCallsEnabled'],
        pulumi.decodeBool,
      ),
      instanceAlias: pulumi.decodeOptional(
        map['instanceAlias'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      multiPartyConferenceEnabled: pulumi.decodeOptional(
        map['multiPartyConferenceEnabled'],
        pulumi.decodeBool,
      ),
      outboundCallsEnabled: pulumi.decodeOptional(
        map['outboundCallsEnabled'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      serviceRole: pulumi.decodeOptional(
        map['serviceRole'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

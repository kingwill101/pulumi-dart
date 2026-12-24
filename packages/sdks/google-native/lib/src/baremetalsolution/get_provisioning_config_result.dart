// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_config_response.dart';
import 'network_config_response.dart';
import 'volume_config_response.dart';

/// Result data returned by getProvisioningConfig.
class const GetProvisioningConfigResult({
  /// URI to Cloud Console UI view of this provisioning config.
  final String? cloudConsoleUri,

  /// Optional. The user-defined identifier of the provisioning config.
  final String? customId,

  /// Email provided to send a confirmation with provisioning config to. Deprecated in favour of email field in request messages.
  final String? email,

  /// A service account to enable customers to access instance credentials upon handover.
  final String? handoverServiceAccount,

  /// Instances to be created.
  final List<InstanceConfigResponse>? instances,

  /// Optional. Location name of this ProvisioningConfig. It is optional only for Intake UI transition period.
  final String? location,

  /// The system-generated name of the provisioning config. This follows the UUID format.
  final String? name,

  /// Networks to be created.
  final List<NetworkConfigResponse>? networks,

  /// Optional. Pod name. Pod is an independent part of infrastructure. Instance can be connected to the assets (networks, volumes, nfsshares) allocated in the same pod only.
  final String? pod,

  /// State of ProvisioningConfig.
  final String? state,

  /// Optional status messages associated with the FAILED state.
  final String? statusMessage,

  /// A generated ticket id to track provisioning request.
  final String? ticketId,

  /// Last update timestamp.
  final String? updateTime,

  /// Volumes to be created.
  final List<VolumeConfigResponse>? volumes,

  /// If true, VPC SC is enabled for the cluster.
  final bool? vpcScEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudConsoleUri': ?cloudConsoleUri,
      'customId': ?customId,
      'email': ?email,
      'handoverServiceAccount': ?handoverServiceAccount,
      'instances': ?switch (instances) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<InstanceConfigResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'name': ?name,
      'networks': ?switch (networks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<NetworkConfigResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'pod': ?pod,
      'state': ?state,
      'statusMessage': ?statusMessage,
      'ticketId': ?ticketId,
      'updateTime': ?updateTime,
      'volumes': ?switch (volumes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<VolumeConfigResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'vpcScEnabled': ?vpcScEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudConsoleUri: pulumi.decodeOptional(
        map['cloudConsoleUri'],
        pulumi.decodeString,
      ),
      customId: pulumi.decodeOptional(map['customId'], pulumi.decodeString),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      handoverServiceAccount: pulumi.decodeOptional(
        map['handoverServiceAccount'],
        pulumi.decodeString,
      ),
      instances: pulumi.decodeOptional(
        map['instances'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceConfigResponse.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networks: pulumi.decodeOptional(
        map['networks'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkConfigResponse.fromMap),
      ),
      pod: pulumi.decodeOptional(map['pod'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      ticketId: pulumi.decodeOptional(map['ticketId'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      volumes: pulumi.decodeOptional(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, VolumeConfigResponse.fromMap),
      ),
      vpcScEnabled: pulumi.decodeOptional(
        map['vpcScEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}

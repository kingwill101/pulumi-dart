// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_config.dart';
import 'network_config.dart';
import 'volume_config.dart';

/// {@template pulumi_baremetalsolution_v2_provisioning_config_args_doc}
/// The set of arguments for ProvisioningConfig.
/// {@endtemplate}
/// {@macro pulumi_baremetalsolution_v2_provisioning_config_args_doc}
class const ProvisioningConfigArgs({
  /// Optional. The user-defined identifier of the provisioning config.
  final pulumi.Input<String?>? customId,

  /// Email provided to send a confirmation with provisioning config to. Deprecated in favour of email field in request messages.
  final pulumi.Input<String?>? email,

  /// A service account to enable customers to access instance credentials upon handover.
  final pulumi.Input<String?>? handoverServiceAccount,

  /// Instances to be created.
  final pulumi.Input<List<InstanceConfig>?>? instances,

  /// Optional. Location name of this ProvisioningConfig. It is optional only for Intake UI transition period.
  final pulumi.Input<String?>? location,

  /// Networks to be created.
  final pulumi.Input<List<NetworkConfig>?>? networks,

  /// Optional. Pod name. Pod is an independent part of infrastructure. Instance can be connected to the assets (networks, volumes, nfsshares) allocated in the same pod only.
  final pulumi.Input<String?>? pod,
  final pulumi.Input<String?>? project,

  /// Optional status messages associated with the FAILED state.
  final pulumi.Input<String?>? statusMessage,

  /// A generated ticket id to track provisioning request.
  final pulumi.Input<String?>? ticketId,

  /// Volumes to be created.
  final pulumi.Input<List<VolumeConfig>?>? volumes,

  /// If true, VPC SC is enabled for the cluster.
  final pulumi.Input<bool?>? vpcScEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customId': ?customId,
      'email': ?email,
      'handoverServiceAccount': ?handoverServiceAccount,
      'instances':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceConfig>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<InstanceConfig, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'networks':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkConfig>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<NetworkConfig, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'pod': ?pod,
      'project': ?project,
      'statusMessage': ?statusMessage,
      'ticketId': ?ticketId,
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeConfig>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<VolumeConfig, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'vpcScEnabled': ?vpcScEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customId: pulumi.decodeOptionalInput(
        map['customId'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      handoverServiceAccount: pulumi.decodeOptionalInput(
        map['handoverServiceAccount'],
        pulumi.decodeString,
      ),
      instances: pulumi.decodeOptionalInput(
        map['instances'],
        (value) => pulumi.decodeObjectList(value, InstanceConfig.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networks: pulumi.decodeOptionalInput(
        map['networks'],
        (value) => pulumi.decodeObjectList(value, NetworkConfig.fromMap),
      ),
      pod: pulumi.decodeOptionalInput(map['pod'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptionalInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      ticketId: pulumi.decodeOptionalInput(
        map['ticketId'],
        pulumi.decodeString,
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, VolumeConfig.fromMap),
      ),
      vpcScEnabled: pulumi.decodeOptionalInput(
        map['vpcScEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}

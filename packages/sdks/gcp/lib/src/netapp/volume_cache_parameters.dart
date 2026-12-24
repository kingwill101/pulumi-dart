// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_cache_parameters_cache_config.dart';

class const VolumeCacheParameters({
  /// Optional. Configuration of the cache volume.
  /// Structure is documented below.
  final pulumi.Input<VolumeCacheParametersCacheConfig?>? cacheConfig,

  /// (Output)
  /// State of the cache volume indicating the peering status.
  final pulumi.Input<String?>? cacheState,

  /// (Output)
  /// Copy-paste-able commands to be used on user's ONTAP to accept peering requests.
  final pulumi.Input<String?>? command,

  /// Optional. Field indicating whether cache volume as global file lock enabled.
  final pulumi.Input<bool?>? enableGlobalFileLock,

  /// (Output)
  /// Temporary passphrase generated to accept cluster peering command.
  final pulumi.Input<String?>? passphrase,

  /// Required. Name of the origin volume's ONTAP cluster.
  final pulumi.Input<String?>? peerClusterName,

  /// Required. List of IC LIF addresses of the origin volume's ONTAP cluster.
  final pulumi.Input<List<String>?>? peerIpAddresses,

  /// Required. Name of the origin volume's SVM.
  final pulumi.Input<String?>? peerSvmName,

  /// Required. Name of the origin volume for the cache volume.
  final pulumi.Input<String?>? peerVolumeName,

  /// Optional. Expiration time for the peering command to be executed on user's ONTAP. A timestamp in RFC3339 UTC "Zulu" format. Examples: "2023-06-22T09:13:01.617Z".
  final pulumi.Input<String?>? peeringCommandExpiryTime,

  /// (Output)
  /// Detailed description of the current cache state.
  final pulumi.Input<String?>? stateDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeCacheParametersCacheConfig,
            Map<String, dynamic>
          >(cacheConfig, (value) => value.toMap()),
      'cacheState': ?cacheState,
      'command': ?command,
      'enableGlobalFileLock': ?enableGlobalFileLock,
      'passphrase': ?passphrase,
      'peerClusterName': ?peerClusterName,
      'peerIpAddresses': ?peerIpAddresses,
      'peerSvmName': ?peerSvmName,
      'peerVolumeName': ?peerVolumeName,
      'peeringCommandExpiryTime': ?peeringCommandExpiryTime,
      'stateDetails': ?stateDetails,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheConfig: pulumi.decodeOptionalObjectInput(
        map['cacheConfig'],
        VolumeCacheParametersCacheConfig.fromMap,
      ),
      cacheState: pulumi.decodeOptionalInput(
        map['cacheState'],
        pulumi.decodeString,
      ),
      command: pulumi.decodeOptionalInput(map['command'], pulumi.decodeString),
      enableGlobalFileLock: pulumi.decodeOptionalInput(
        map['enableGlobalFileLock'],
        pulumi.decodeBool,
      ),
      passphrase: pulumi.decodeOptionalInput(
        map['passphrase'],
        pulumi.decodeString,
      ),
      peerClusterName: pulumi.decodeOptionalInput(
        map['peerClusterName'],
        pulumi.decodeString,
      ),
      peerIpAddresses: pulumi.decodeOptionalInput(
        map['peerIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      peerSvmName: pulumi.decodeOptionalInput(
        map['peerSvmName'],
        pulumi.decodeString,
      ),
      peerVolumeName: pulumi.decodeOptionalInput(
        map['peerVolumeName'],
        pulumi.decodeString,
      ),
      peeringCommandExpiryTime: pulumi.decodeOptionalInput(
        map['peeringCommandExpiryTime'],
        pulumi.decodeString,
      ),
      stateDetails: pulumi.decodeOptionalInput(
        map['stateDetails'],
        pulumi.decodeString,
      ),
    );
  }
}

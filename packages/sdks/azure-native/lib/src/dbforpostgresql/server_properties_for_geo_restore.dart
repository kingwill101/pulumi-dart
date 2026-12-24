// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssl_enforcement_enum.dart';
import 'storage_profile.dart';

/// The properties used to create a new server by restoring to a different region from a geo replicated backup.
class const ServerPropertiesForGeoRestore({
  /// The mode to create a new server.
  /// Expected value is 'GeoRestore'.
  required final pulumi.Input<String> createMode,

  /// Status showing whether the server enabled infrastructure encryption.
  final pulumi.Input<dynamic>? infrastructureEncryption,

  /// Enforce a minimal Tls version for the server.
  final pulumi.Input<dynamic>? minimalTlsVersion,

  /// Whether or not public network access is allowed for this server. Value is optional but if passed in, must be 'Enabled' or 'Disabled'
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// The source server id to restore from.
  required final pulumi.Input<String> sourceServerId,

  /// Enable ssl enforcement or not when connect to server.
  final pulumi.Input<SslEnforcementEnum?>? sslEnforcement,

  /// Storage profile of a server.
  final pulumi.Input<StorageProfile?>? storageProfile,

  /// Server version.
  final pulumi.Input<dynamic>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createMode': createMode,
      'infrastructureEncryption': ?infrastructureEncryption,
      'minimalTlsVersion': ?minimalTlsVersion,
      'publicNetworkAccess': ?publicNetworkAccess,
      'sourceServerId': sourceServerId,
      'sslEnforcement':
          ?pulumi.Input.mapOptionalInputValue<SslEnforcementEnum, String>(
            sslEnforcement,
            (value) => value.wireValue,
          ),
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            StorageProfile,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createMode: pulumi.decodeInput(map['createMode'], pulumi.decodeString),
      infrastructureEncryption: pulumi.decodeOptionalInput(
        map['infrastructureEncryption'],
        (value) => value,
      ),
      minimalTlsVersion: pulumi.decodeOptionalInput(
        map['minimalTlsVersion'],
        (value) => value,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      sourceServerId: pulumi.decodeInput(
        map['sourceServerId'],
        pulumi.decodeString,
      ),
      sslEnforcement: pulumi.decodeEnumOptionalInput(
        map['sslEnforcement'],
        SslEnforcementEnum.fromValue,
      ),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        StorageProfile.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], (value) => value),
    );
  }
}

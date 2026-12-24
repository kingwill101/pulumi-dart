// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssl_enforcement_enum.dart';
import 'storage_profile.dart';

/// The properties used to create a new server.
class const ServerPropertiesForDefaultCreate({
  /// The administrator's login name of a server. Can only be specified when the server is being created (and is required for creation). The login name is required when updating password.
  required final pulumi.Input<String> administratorLogin,

  /// The password of the administrator login.
  required final pulumi.Input<String> administratorLoginPassword,

  /// The mode to create a new server.
  /// Expected value is 'Default'.
  required final pulumi.Input<String> createMode,

  /// Status showing whether the server enabled infrastructure encryption.
  final pulumi.Input<dynamic>? infrastructureEncryption,

  /// Enforce a minimal Tls version for the server.
  final pulumi.Input<dynamic>? minimalTlsVersion,

  /// Whether or not public network access is allowed for this server. Value is optional but if passed in, must be 'Enabled' or 'Disabled'
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// Enable ssl enforcement or not when connect to server.
  final pulumi.Input<SslEnforcementEnum?>? sslEnforcement,

  /// Storage profile of a server.
  final pulumi.Input<StorageProfile?>? storageProfile,

  /// Server version.
  final pulumi.Input<dynamic>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': administratorLogin,
      'administratorLoginPassword': administratorLoginPassword,
      'createMode': createMode,
      'infrastructureEncryption': ?infrastructureEncryption,
      'minimalTlsVersion': ?minimalTlsVersion,
      'publicNetworkAccess': ?publicNetworkAccess,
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
      administratorLogin: pulumi.decodeInput(
        map['administratorLogin'],
        pulumi.decodeString,
      ),
      administratorLoginPassword: pulumi.decodeInput(
        map['administratorLoginPassword'],
        pulumi.decodeString,
      ),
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

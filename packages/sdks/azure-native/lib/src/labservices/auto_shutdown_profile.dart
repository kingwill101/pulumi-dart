// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enable_state.dart';
import 'shutdown_on_idle_mode.dart';

/// Profile for how to handle shutting down virtual machines.
class AutoShutdownProfile {
  /// The amount of time a VM will stay running after a user disconnects if this behavior is enabled.
  final pulumi.Input<String?>? disconnectDelay;

  /// The amount of time a VM will idle before it is shutdown if this behavior is enabled.
  final pulumi.Input<String?>? idleDelay;

  /// The amount of time a VM will stay running before it is shutdown if no connection is made and this behavior is enabled.
  final pulumi.Input<String?>? noConnectDelay;

  /// Whether shutdown on disconnect is enabled
  final pulumi.Input<EnableState?>? shutdownOnDisconnect;

  /// Whether a VM will get shutdown when it has idled for a period of time.
  final pulumi.Input<ShutdownOnIdleMode?>? shutdownOnIdle;

  /// Whether a VM will get shutdown when it hasn't been connected to after a period of time.
  final pulumi.Input<EnableState?>? shutdownWhenNotConnected;

  /// Creates a new [AutoShutdownProfile].
  /// [disconnectDelay] The amount of time a VM will stay running after a user disconnects if this behavior is enabled.
  /// [idleDelay] The amount of time a VM will idle before it is shutdown if this behavior is enabled.
  /// [noConnectDelay] The amount of time a VM will stay running before it is shutdown if no connection is made and this behavior is enabled.
  /// [shutdownOnDisconnect] Whether shutdown on disconnect is enabled
  /// [shutdownOnIdle] Whether a VM will get shutdown when it has idled for a period of time.
  /// [shutdownWhenNotConnected] Whether a VM will get shutdown when it hasn't been connected to after a period of time.
  new({
    this.disconnectDelay,
    this.idleDelay,
    this.noConnectDelay,
    pulumi.Input<EnableState?>? shutdownOnDisconnect,
    pulumi.Input<ShutdownOnIdleMode?>? shutdownOnIdle,
    pulumi.Input<EnableState?>? shutdownWhenNotConnected,
  }) : shutdownOnDisconnect =
           shutdownOnDisconnect ??
           pulumi.Input.fromValue(EnableState.fromValue('Disabled')),
       shutdownOnIdle =
           shutdownOnIdle ??
           pulumi.Input.fromValue(ShutdownOnIdleMode.fromValue('None')),
       shutdownWhenNotConnected =
           shutdownWhenNotConnected ??
           pulumi.Input.fromValue(EnableState.fromValue('Disabled'));

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disconnectDelay': ?disconnectDelay,
      'idleDelay': ?idleDelay,
      'noConnectDelay': ?noConnectDelay,
      'shutdownOnDisconnect':
          ?pulumi.Input.mapOptionalInputValue<EnableState, String>(
            shutdownOnDisconnect,
            (value) => value.wireValue,
          ),
      'shutdownOnIdle':
          ?pulumi.Input.mapOptionalInputValue<ShutdownOnIdleMode, String>(
            shutdownOnIdle,
            (value) => value.wireValue,
          ),
      'shutdownWhenNotConnected':
          ?pulumi.Input.mapOptionalInputValue<EnableState, String>(
            shutdownWhenNotConnected,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disconnectDelay: pulumi.decodeOptionalInput(
        map['disconnectDelay'],
        pulumi.decodeString,
      ),
      idleDelay: pulumi.decodeOptionalInput(
        map['idleDelay'],
        pulumi.decodeString,
      ),
      noConnectDelay: pulumi.decodeOptionalInput(
        map['noConnectDelay'],
        pulumi.decodeString,
      ),
      shutdownOnDisconnect: pulumi.decodeEnumOptionalInput(
        map['shutdownOnDisconnect'],
        EnableState.fromValue,
      ),
      shutdownOnIdle: pulumi.decodeEnumOptionalInput(
        map['shutdownOnIdle'],
        ShutdownOnIdleMode.fromValue,
      ),
      shutdownWhenNotConnected: pulumi.decodeEnumOptionalInput(
        map['shutdownWhenNotConnected'],
        EnableState.fromValue,
      ),
    );
  }
}

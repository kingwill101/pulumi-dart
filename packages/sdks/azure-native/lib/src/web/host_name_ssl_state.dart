// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'host_type.dart';
import 'ssl_state.dart';

/// SSL-enabled hostname.
class const HostNameSslState({
  /// Indicates whether the hostname is a standard or repository hostname.
  final pulumi.Input<HostType?>? hostType,

  /// Hostname.
  final pulumi.Input<String?>? name,

  /// SSL type.
  final pulumi.Input<SslState?>? sslState,

  /// SSL certificate thumbprint.
  final pulumi.Input<String?>? thumbprint,

  /// Set to &lt;code&gt;true&lt;/code&gt; to update existing hostname.
  final pulumi.Input<bool?>? toUpdate,

  /// Virtual IP address assigned to the hostname if IP based SSL is enabled.
  final pulumi.Input<String?>? virtualIP,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostType': ?pulumi.Input.mapOptionalInputValue<HostType, String>(
        hostType,
        (value) => value.wireValue,
      ),
      'name': ?name,
      'sslState': ?pulumi.Input.mapOptionalInputValue<SslState, String>(
        sslState,
        (value) => value.wireValue,
      ),
      'thumbprint': ?thumbprint,
      'toUpdate': ?toUpdate,
      'virtualIP': ?virtualIP,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostType: pulumi.decodeEnumOptionalInput(
        map['hostType'],
        HostType.fromValue,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sslState: pulumi.decodeEnumOptionalInput(
        map['sslState'],
        SslState.fromValue,
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
      toUpdate: pulumi.decodeOptionalInput(map['toUpdate'], pulumi.decodeBool),
      virtualIP: pulumi.decodeOptionalInput(
        map['virtualIP'],
        pulumi.decodeString,
      ),
    );
  }
}

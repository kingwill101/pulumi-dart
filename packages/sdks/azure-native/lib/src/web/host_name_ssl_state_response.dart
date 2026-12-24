// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SSL-enabled hostname.
class const HostNameSslStateResponse({
  /// Indicates whether the hostname is a standard or repository hostname.
  final pulumi.Input<String?>? hostType,

  /// Hostname.
  final pulumi.Input<String?>? name,

  /// SSL type.
  final pulumi.Input<String?>? sslState,

  /// SSL certificate thumbprint.
  final pulumi.Input<String?>? thumbprint,

  /// Set to &lt;code&gt;true&lt;/code&gt; to update existing hostname.
  final pulumi.Input<bool?>? toUpdate,

  /// Virtual IP address assigned to the hostname if IP based SSL is enabled.
  final pulumi.Input<String?>? virtualIP,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostType': ?hostType,
      'name': ?name,
      'sslState': ?sslState,
      'thumbprint': ?thumbprint,
      'toUpdate': ?toUpdate,
      'virtualIP': ?virtualIP,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostType: pulumi.decodeOptionalInput(
        map['hostType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sslState: pulumi.decodeOptionalInput(
        map['sslState'],
        pulumi.decodeString,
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

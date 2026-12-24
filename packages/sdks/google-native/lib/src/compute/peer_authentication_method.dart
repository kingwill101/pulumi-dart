// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mutual_tls.dart';

/// [Deprecated] Configuration for the peer authentication method. Configuration for the peer authentication method.
class const PeerAuthenticationMethod({
  /// Set if mTLS is used for peer authentication.
  final pulumi.Input<MutualTls?>? mtls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mtls':
          ?pulumi.Input.mapOptionalInputValue<MutualTls, Map<String, dynamic>>(
            mtls,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mtls: pulumi.decodeOptionalObjectInput(map['mtls'], MutualTls.fromMap),
    );
  }
}

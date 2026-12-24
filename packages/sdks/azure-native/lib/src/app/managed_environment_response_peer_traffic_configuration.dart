// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_environment_response_encryption.dart';

/// Peer traffic settings for the Managed Environment
class const ManagedEnvironmentResponsePeerTrafficConfiguration({
  /// Peer traffic encryption settings for the Managed Environment
  final pulumi.Input<ManagedEnvironmentResponseEncryption?>? encryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedEnvironmentResponseEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        ManagedEnvironmentResponseEncryption.fromMap,
      ),
    );
  }
}

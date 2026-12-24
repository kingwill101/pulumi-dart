// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'symmetric_key_response.dart';

/// Authentication mechanism for IoT devices.
class const AuthenticationResponse({
  /// Symmetric key for authentication.
  final pulumi.Input<SymmetricKeyResponse?>? symmetricKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'symmetricKey':
          ?pulumi.Input.mapOptionalInputValue<
            SymmetricKeyResponse,
            Map<String, dynamic>
          >(symmetricKey, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      symmetricKey: pulumi.decodeOptionalObjectInput(
        map['symmetricKey'],
        SymmetricKeyResponse.fromMap,
      ),
    );
  }
}

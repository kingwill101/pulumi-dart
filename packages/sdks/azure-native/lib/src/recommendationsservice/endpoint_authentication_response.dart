// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Service endpoints authentication details.
class const EndpointAuthenticationResponse({
  /// AAD tenant ID.
  final pulumi.Input<String?>? aadTenantID,

  /// AAD principal ID.
  final pulumi.Input<String?>? principalID,

  /// AAD principal type.
  final pulumi.Input<String?>? principalType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadTenantID': ?aadTenantID,
      'principalID': ?principalID,
      'principalType': ?principalType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadTenantID: pulumi.decodeOptionalInput(
        map['aadTenantID'],
        pulumi.decodeString,
      ),
      principalID: pulumi.decodeOptionalInput(
        map['principalID'],
        pulumi.decodeString,
      ),
      principalType: pulumi.decodeOptionalInput(
        map['principalType'],
        pulumi.decodeString,
      ),
    );
  }
}

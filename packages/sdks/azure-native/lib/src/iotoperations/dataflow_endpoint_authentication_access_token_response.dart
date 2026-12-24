// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DataflowEndpoint Authentication Access Token properties
class const DataflowEndpointAuthenticationAccessTokenResponse({
  /// Token secret name.
  required final pulumi.Input<String> secretRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secretRef': secretRef};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretRef: pulumi.decodeInput(map['secretRef'], pulumi.decodeString),
    );
  }
}

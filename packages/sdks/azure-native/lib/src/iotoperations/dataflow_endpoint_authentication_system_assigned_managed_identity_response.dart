// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DataflowEndpoint Authentication SystemAssignedManagedIdentity properties
class const DataflowEndpointAuthenticationSystemAssignedManagedIdentityResponse({
  /// Audience of the service to authenticate against. Optional; defaults to the audience for Service host configuration.
  final pulumi.Input<String?>? audience,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'audience': ?audience};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeOptionalInput(
        map['audience'],
        pulumi.decodeString,
      ),
    );
  }
}

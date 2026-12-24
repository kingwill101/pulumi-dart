// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CurationEndpointApplicationIntegrationEndpointDetails({
  /// The API trigger ID of the Application Integration workflow.
  required final pulumi.Input<String> triggerId,

  /// The endpoint URI should be a valid REST URI for triggering an Application
  /// Integration.
  /// Format:
  /// `https://integrations.googleapis.com/v1/{name=projects/*/locations/*/integrations/*}:execute`
  /// or
  /// `https://{location}-integrations.googleapis.com/v1/{name=projects/*/locations/*/integrations/*}:execute`
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'triggerId': triggerId, 'uri': uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      triggerId: pulumi.decodeInput(map['triggerId'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}

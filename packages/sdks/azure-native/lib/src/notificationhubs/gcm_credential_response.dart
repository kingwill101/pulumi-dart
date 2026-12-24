// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of a NotificationHub GcmCredential.
class const GcmCredentialResponse({
  /// Gets or sets the GCM endpoint.
  final pulumi.Input<String?>? gcmEndpoint,

  /// Gets or sets the Google API key.
  required final pulumi.Input<String> googleApiKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcmEndpoint': ?gcmEndpoint,
      'googleApiKey': googleApiKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcmEndpoint: pulumi.decodeOptionalInput(
        map['gcmEndpoint'],
        pulumi.decodeString,
      ),
      googleApiKey: pulumi.decodeInput(
        map['googleApiKey'],
        pulumi.decodeString,
      ),
    );
  }
}

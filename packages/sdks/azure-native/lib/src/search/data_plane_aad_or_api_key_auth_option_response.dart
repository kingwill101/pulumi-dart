// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates that either the API key or an access token from a Microsoft Entra ID tenant can be used for authentication.
class const DataPlaneAadOrApiKeyAuthOptionResponse({
  /// Describes what response the data plane API of a search service would send for requests that failed authentication.
  final pulumi.Input<String?>? aadAuthFailureMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'aadAuthFailureMode': ?aadAuthFailureMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadAuthFailureMode: pulumi.decodeOptionalInput(
        map['aadAuthFailureMode'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cross-Origin Resource Sharing (CORS) settings for the app.
class const CorsSettingsResponse({
  /// Gets or sets the list of origins that should be allowed to make cross-origin
  /// calls (for example: http://example.com:12345). Use "*" to allow all.
  final pulumi.Input<List<String>?>? allowedOrigins,

  /// Gets or sets whether CORS requests with credentials are allowed. See
  /// https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS#Requests_with_credentials
  /// for more details.
  final pulumi.Input<bool?>? supportCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedOrigins': ?allowedOrigins,
      'supportCredentials': ?supportCredentials,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedOrigins: pulumi.decodeOptionalInput(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportCredentials: pulumi.decodeOptionalInput(
        map['supportCredentials'],
        pulumi.decodeBool,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Authentication configuration information
class const ServiceAuthenticationConfigurationInfoResponse({
  /// The audience url for the service
  final pulumi.Input<String?>? audience,

  /// The authority url for the service
  final pulumi.Input<String?>? authority,

  /// If the SMART on FHIR proxy is enabled
  final pulumi.Input<bool?>? smartProxyEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audience': ?audience,
      'authority': ?authority,
      'smartProxyEnabled': ?smartProxyEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeOptionalInput(
        map['audience'],
        pulumi.decodeString,
      ),
      authority: pulumi.decodeOptionalInput(
        map['authority'],
        pulumi.decodeString,
      ),
      smartProxyEnabled: pulumi.decodeOptionalInput(
        map['smartProxyEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines server trust settings for an endpoint.
class const TrustSettingsResponse({
  /// Defines a secret reference for certificates to trust.
  final pulumi.Input<String?>? trustList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'trustList': ?trustList};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      trustList: pulumi.decodeOptionalInput(
        map['trustList'],
        pulumi.decodeString,
      ),
    );
  }
}

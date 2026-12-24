// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// API license information
class const ApiLicenseInformationResponse({
  /// The license name used for the API
  final pulumi.Input<String?>? name,

  /// A URL to the license used for the API. MUST be in the format of a URL
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'url': ?url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}

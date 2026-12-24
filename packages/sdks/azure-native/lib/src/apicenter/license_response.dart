// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The license information for the API.
class const LicenseResponse({
  /// SPDX license information for the API. The identifier field is mutually
  /// exclusive of the URL field.
  final pulumi.Input<String?>? identifier,

  /// Name of the license.
  final pulumi.Input<String?>? name,

  /// URL pointing to the license details. The URL field is mutually exclusive of the
  /// identifier field.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identifier': ?identifier,
      'name': ?name,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}

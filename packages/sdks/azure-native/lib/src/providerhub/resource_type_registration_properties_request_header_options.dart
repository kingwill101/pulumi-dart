// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The request header options.
class const ResourceTypeRegistrationPropertiesRequestHeaderOptions({
  /// The opt in headers.
  final pulumi.Input<dynamic>? optInHeaders,

  /// The opt out headers.
  final pulumi.Input<dynamic>? optOutHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'optInHeaders': ?optInHeaders,
      'optOutHeaders': ?optOutHeaders,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      optInHeaders: pulumi.decodeOptionalInput(
        map['optInHeaders'],
        (value) => value,
      ),
      optOutHeaders: pulumi.decodeOptionalInput(
        map['optOutHeaders'],
        (value) => value,
      ),
    );
  }
}

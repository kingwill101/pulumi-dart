// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The request header options.
class const ResourceProviderManifestPropertiesRequestHeaderOptionsResponse({
  /// The opt in headers.
  final pulumi.Input<String?>? optInHeaders,

  /// The opt out headers.
  final pulumi.Input<String?>? optOutHeaders,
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
        pulumi.decodeString,
      ),
      optOutHeaders: pulumi.decodeOptionalInput(
        map['optOutHeaders'],
        pulumi.decodeString,
      ),
    );
  }
}

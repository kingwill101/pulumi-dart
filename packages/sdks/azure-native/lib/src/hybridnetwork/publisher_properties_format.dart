// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// publisher properties.
class const PublisherPropertiesFormat({
  /// The publisher scope.
  final pulumi.Input<dynamic>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scope': ?scope};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scope: pulumi.decodeOptionalInput(map['scope'], (value) => value),
    );
  }
}

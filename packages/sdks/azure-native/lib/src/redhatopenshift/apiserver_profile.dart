// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// APIServerProfile represents an API server profile.
class const APIServerProfile({
  /// API server visibility.
  final pulumi.Input<dynamic>? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'visibility': ?visibility};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      visibility: pulumi.decodeOptionalInput(
        map['visibility'],
        (value) => value,
      ),
    );
  }
}

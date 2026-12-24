// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// State common to all model types. Includes publishing and validation information.
class const ModelState({
  /// Indicates if this model has been published.
  final pulumi.Input<bool?>? published,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'published': ?published};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      published: pulumi.decodeOptionalInput(
        map['published'],
        pulumi.decodeBool,
      ),
    );
  }
}

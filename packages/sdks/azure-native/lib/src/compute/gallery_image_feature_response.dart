// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A feature for gallery image.
class const GalleryImageFeatureResponse({
  /// The name of the gallery image feature.
  final pulumi.Input<String?>? name,

  /// The minimum gallery image version which supports this feature.
  final pulumi.Input<String?>? startsAtVersion,

  /// The value of the gallery image feature.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'startsAtVersion': ?startsAtVersion,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      startsAtVersion: pulumi.decodeOptionalInput(
        map['startsAtVersion'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LaunchGroup({
  /// Specifies the description of the launch group.
  final pulumi.Input<String?>? description,

  /// Specifies the name of the feature that the launch is using.
  required final pulumi.Input<String> feature,

  /// Specifies the name of the lahnch group.
  required final pulumi.Input<String> name,

  /// Specifies the feature variation to use for this launch group.
  required final pulumi.Input<String> variation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'feature': feature,
      'name': name,
      'variation': variation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      feature: pulumi.decodeInput(map['feature'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      variation: pulumi.decodeInput(map['variation'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LifecyclePolicyResourceSelectionRecipe({
  /// The name of an Image Builder recipe that the lifecycle policy uses for resource selection.
  required final pulumi.Input<String> name,

  /// The version of the Image Builder recipe specified by the `name` field. Wildcard semantic version is supported (e.g. `1.0.x`, `1.x.x`, `x.x.x`).
  required final pulumi.Input<String> semanticVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'semanticVersion': semanticVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      semanticVersion: pulumi.decodeInput(
        map['semanticVersion'],
        pulumi.decodeString,
      ),
    );
  }
}

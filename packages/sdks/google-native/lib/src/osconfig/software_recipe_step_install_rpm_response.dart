// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Installs an rpm file via the rpm utility.
class const SoftwareRecipeStepInstallRpmResponse({
  /// The id of the relevant artifact in the recipe.
  required final pulumi.Input<String> artifactId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'artifactId': artifactId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactId: pulumi.decodeInput(map['artifactId'], pulumi.decodeString),
    );
  }
}

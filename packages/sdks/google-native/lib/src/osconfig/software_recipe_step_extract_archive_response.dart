// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Extracts an archive of the type specified in the specified directory.
class const SoftwareRecipeStepExtractArchiveResponse({
  /// The id of the relevant artifact in the recipe.
  required final pulumi.Input<String> artifactId,

  /// Directory to extract archive to. Defaults to `/` on Linux or `C:\` on Windows.
  required final pulumi.Input<String> destination,

  /// The type of the archive to extract.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactId': artifactId,
      'destination': destination,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactId: pulumi.decodeInput(map['artifactId'], pulumi.decodeString),
      destination: pulumi.decodeInput(map['destination'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

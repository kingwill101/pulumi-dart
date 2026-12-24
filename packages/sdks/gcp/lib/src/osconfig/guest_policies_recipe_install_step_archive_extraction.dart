// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GuestPoliciesRecipeInstallStepArchiveExtraction({
  /// The id of the relevant artifact in the recipe.
  required final pulumi.Input<String> artifactId,

  /// Directory to extract archive to. Defaults to / on Linux or C:\ on Windows.
  final pulumi.Input<String?>? destination,

  /// The type of the archive to extract.
  /// Possible values are: `TAR`, `TAR_GZIP`, `TAR_BZIP`, `TAR_LZMA`, `TAR_XZ`, `ZIP`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactId': artifactId,
      'destination': ?destination,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactId: pulumi.decodeInput(map['artifactId'], pulumi.decodeString),
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

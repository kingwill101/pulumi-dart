// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'software_recipe_step_extract_archive_type.dart';

/// Extracts an archive of the type specified in the specified directory.
class const SoftwareRecipeStepExtractArchive({
  /// The id of the relevant artifact in the recipe.
  required final pulumi.Input<String> artifactId,

  /// Directory to extract archive to. Defaults to `/` on Linux or `C:\` on Windows.
  final pulumi.Input<String?>? destination,

  /// The type of the archive to extract.
  required final pulumi.Input<SoftwareRecipeStepExtractArchiveType> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactId': artifactId,
      'destination': ?destination,
      'type':
          pulumi.Input.mapInputValue<
            SoftwareRecipeStepExtractArchiveType,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactId: pulumi.decodeInput(map['artifactId'], pulumi.decodeString),
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumInput(
        map['type'],
        SoftwareRecipeStepExtractArchiveType.fromValue,
      ),
    );
  }
}

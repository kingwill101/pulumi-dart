// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Installs an MSI file.
class const SoftwareRecipeStepInstallMsiResponse({
  /// Return codes that indicate that the software installed or updated successfully. Behaviour defaults to [0]
  required final pulumi.Input<List<int>> allowedExitCodes,

  /// The id of the relevant artifact in the recipe.
  required final pulumi.Input<String> artifactId,

  /// The flags to use when installing the MSI defaults to ["/i"] (i.e. the install flag).
  required final pulumi.Input<List<String>> flags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedExitCodes': allowedExitCodes,
      'artifactId': artifactId,
      'flags': flags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedExitCodes: pulumi.decodeInput(
        map['allowedExitCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      artifactId: pulumi.decodeInput(map['artifactId'], pulumi.decodeString),
      flags: pulumi.decodeInput(
        map['flags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

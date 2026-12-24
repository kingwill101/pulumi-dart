// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectDataAutomationLibraryConfigurationLibrary({
  /// ARN of the data automation library.
  required final pulumi.Input<String> libraryArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'libraryArn': libraryArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      libraryArn: pulumi.decodeInput(map['libraryArn'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the file share configuration for scenarios where transport directory fileshare is not created or required.
class const SkipFileShareConfigurationResponse({
  /// The type of file share config.
  /// Expected value is 'Skip'.
  required final pulumi.Input<String> configurationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'configurationType': configurationType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationType: pulumi.decodeInput(
        map['configurationType'],
        pulumi.decodeString,
      ),
    );
  }
}

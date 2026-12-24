// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// App service container settings.
class const AppSvcContainerSettingsResponse({
  /// Gets or sets the isolation required.
  required final pulumi.Input<bool> isolationRequired,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'isolationRequired': isolationRequired};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isolationRequired: pulumi.decodeInput(
        map['isolationRequired'],
        pulumi.decodeBool,
      ),
    );
  }
}

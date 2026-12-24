// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Runtime settings for the App Engine flexible environment.
class const FlexibleRuntimeSettingsAppengineV1beta({
  /// The operating system of the application runtime.
  final pulumi.Input<String?>? operatingSystem,

  /// The runtime version of an App Engine flexible application.
  final pulumi.Input<String?>? runtimeVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operatingSystem': ?operatingSystem,
      'runtimeVersion': ?runtimeVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operatingSystem: pulumi.decodeOptionalInput(
        map['operatingSystem'],
        pulumi.decodeString,
      ),
      runtimeVersion: pulumi.decodeOptionalInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
    );
  }
}

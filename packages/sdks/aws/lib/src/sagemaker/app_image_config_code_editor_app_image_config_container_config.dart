// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppImageConfigCodeEditorAppImageConfigContainerConfig({
  /// The arguments for the container when you're running the application.
  final pulumi.Input<List<String>?>? containerArguments,

  /// The entrypoint used to run the application in the container.
  final pulumi.Input<List<String>?>? containerEntrypoints,

  /// The environment variables to set in the container.
  final pulumi.Input<Map<String, String>?>? containerEnvironmentVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerArguments': ?containerArguments,
      'containerEntrypoints': ?containerEntrypoints,
      'containerEnvironmentVariables': ?containerEnvironmentVariables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerArguments: pulumi.decodeOptionalInput(
        map['containerArguments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containerEntrypoints: pulumi.decodeOptionalInput(
        map['containerEntrypoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containerEnvironmentVariables: pulumi.decodeOptionalInput(
        map['containerEnvironmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

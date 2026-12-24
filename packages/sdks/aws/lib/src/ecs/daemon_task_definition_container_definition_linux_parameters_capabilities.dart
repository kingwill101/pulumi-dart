// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DaemonTaskDefinitionContainerDefinitionLinuxParametersCapabilities({
  /// Linux capabilities for the container that have been added to the default configuration provided by Docker.
  final pulumi.Input<List<String>?>? adds,

  /// Linux capabilities for the container that have been removed from the default configuration provided by Docker.
  final pulumi.Input<List<String>?>? drops,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'adds': ?adds, 'drops': ?drops};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adds: pulumi.decodeOptionalInput(
        map['adds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      drops: pulumi.decodeOptionalInput(
        map['drops'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

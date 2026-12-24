// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the connection monitor test group.
class const ConnectionMonitorTestGroupResponse({
  /// List of destination endpoint names.
  required final pulumi.Input<List<String>> destinations,

  /// Value indicating whether test group is disabled.
  final pulumi.Input<bool?>? disable,

  /// The name of the connection monitor test group.
  required final pulumi.Input<String> name,

  /// List of source endpoint names.
  required final pulumi.Input<List<String>> sources,

  /// List of test configuration names.
  required final pulumi.Input<List<String>> testConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations': destinations,
      'disable': ?disable,
      'name': name,
      'sources': sources,
      'testConfigurations': testConfigurations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      disable: pulumi.decodeOptionalInput(map['disable'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sources: pulumi.decodeInput(
        map['sources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      testConfigurations: pulumi.decodeInput(
        map['testConfigurations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

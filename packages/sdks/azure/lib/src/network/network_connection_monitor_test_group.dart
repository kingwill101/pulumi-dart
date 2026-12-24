// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkConnectionMonitorTestGroup({
  /// A list of destination endpoint names.
  required final pulumi.Input<List<String>> destinationEndpoints,

  /// Should the test group be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The name of the test group for the Network Connection Monitor.
  required final pulumi.Input<String> name,

  /// A list of source endpoint names.
  required final pulumi.Input<List<String>> sourceEndpoints,

  /// A list of test configuration names.
  required final pulumi.Input<List<String>> testConfigurationNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationEndpoints': destinationEndpoints,
      'enabled': ?enabled,
      'name': name,
      'sourceEndpoints': sourceEndpoints,
      'testConfigurationNames': testConfigurationNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationEndpoints: pulumi.decodeInput(
        map['destinationEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sourceEndpoints: pulumi.decodeInput(
        map['sourceEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      testConfigurationNames: pulumi.decodeInput(
        map['testConfigurationNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

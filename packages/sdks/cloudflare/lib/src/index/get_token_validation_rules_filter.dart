// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTokenValidationRulesFilter({
  /// Action to take on requests that match operations included in `selector` and fail `expression`.
  /// Available values: "log", "block".
  final pulumi.Input<String?>? action,

  /// Toggle rule on or off.
  final pulumi.Input<bool?>? enabled,

  /// Select rules with this host in `include`.
  final pulumi.Input<String?>? host,

  /// Select rules with this host in `include`.
  final pulumi.Input<String?>? hostname,

  /// Select rules with these IDs.
  final pulumi.Input<String?>? id,

  /// Select rules using any of these token configurations.
  final pulumi.Input<List<String>?>? tokenConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'enabled': ?enabled,
      'host': ?host,
      'hostname': ?hostname,
      'id': ?id,
      'tokenConfigurations': ?tokenConfigurations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      tokenConfigurations: pulumi.decodeOptionalInput(
        map['tokenConfigurations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

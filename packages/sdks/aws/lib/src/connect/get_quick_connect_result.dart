// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_quick_connect_quick_connect_config.dart';

/// Result data returned by getQuickConnect.
class const GetQuickConnectResult({
  /// ARN of the Quick Connect.
  final String? arn,

  /// Description of the Quick Connect.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceId,
  final String? name,

  /// A block that defines the configuration information for the Quick Connect: `quickConnectType` and one of `phoneConfig`, `queueConfig`, `userConfig` . The Quick Connect Config block is documented below.
  final List<GetQuickConnectQuickConnectConfig>? quickConnectConfigs,

  /// Identifier for the Quick Connect.
  final String? quickConnectId,
  final String? region,

  /// Map of tags to assign to the Quick Connect.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'id': ?id,
      'instanceId': ?instanceId,
      'name': ?name,
      'quickConnectConfigs': ?switch (quickConnectConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetQuickConnectQuickConnectConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'quickConnectId': ?quickConnectId,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      quickConnectConfigs: pulumi.decodeOptional(
        map['quickConnectConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetQuickConnectQuickConnectConfig.fromMap,
        ),
      ),
      quickConnectId: pulumi.decodeOptional(
        map['quickConnectId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

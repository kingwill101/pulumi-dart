// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApiKeysItem({
  /// Date and time when the API Key was created.
  required final pulumi.Input<String> createdDate,

  /// Amazon Web Services Marketplace customer identifier, when integrating with the Amazon Web Services SaaS Marketplace.
  required final pulumi.Input<String> customerId,

  /// Description of the API Key.
  required final pulumi.Input<String> description,

  /// Whether the API Key is enabled.
  required final pulumi.Input<bool> enabled,

  /// ID of the API Key.
  required final pulumi.Input<String> id,

  /// Date and time when the API Key was last updated.
  required final pulumi.Input<String> lastUpdatedDate,

  /// Name of the API Key.
  required final pulumi.Input<String> name,

  /// List of stage keys associated with the API Key.
  required final pulumi.Input<List<String>> stageKeys,

  /// Map of tags for the resource.
  required final pulumi.Input<Map<String, String>> tags,

  /// Value of the API Key.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdDate': createdDate,
      'customerId': customerId,
      'description': description,
      'enabled': enabled,
      'id': id,
      'lastUpdatedDate': lastUpdatedDate,
      'name': name,
      'stageKeys': stageKeys,
      'tags': tags,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdDate: pulumi.decodeInput(map['createdDate'], pulumi.decodeString),
      customerId: pulumi.decodeInput(map['customerId'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lastUpdatedDate: pulumi.decodeInput(
        map['lastUpdatedDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      stageKeys: pulumi.decodeInput(
        map['stageKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}

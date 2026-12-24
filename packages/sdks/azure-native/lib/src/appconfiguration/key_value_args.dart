// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appconfiguration_key_value_args_doc}
/// The set of arguments for KeyValue.
/// {@endtemplate}
/// {@macro pulumi_appconfiguration_key_value_args_doc}
class const KeyValueArgs({
  /// The name of the configuration store.
  required final pulumi.Input<String> configStoreName,

  /// The content type of the key-value's value.
  /// Providing a proper content-type can enable transformations of values when they are retrieved by applications.
  final pulumi.Input<String?>? contentType,

  /// Identifier of key and label combination. Key and label are joined by $ character. Label is optional.
  final pulumi.Input<String?>? keyValueName,

  /// The name of the resource group to which the container registry belongs.
  required final pulumi.Input<String> resourceGroupName,

  /// A dictionary of tags that can help identify what a key-value may be applicable for.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The value of the key-value.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configStoreName': configStoreName,
      'contentType': ?contentType,
      'keyValueName': ?keyValueName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configStoreName: pulumi.decodeInput(
        map['configStoreName'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      keyValueName: pulumi.decodeOptionalInput(
        map['keyValueName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}

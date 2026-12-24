// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appconfiguration_get_configuration_key_get_configuration_key_args_doc}
/// Arguments for getConfigurationKey.
/// {@endtemplate}
/// {@macro pulumi_appconfiguration_get_configuration_key_get_configuration_key_args_doc}
class const GetConfigurationKeyArgs({
  /// Specifies the id of the App Configuration.
  required final pulumi.Input<String> configurationStoreId,

  /// The name of the App Configuration Key.
  required final pulumi.Input<String> key,

  /// The label of the App Configuration Key.
  final pulumi.Input<String?>? label,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationStoreId': configurationStoreId,
      'key': key,
      'label': ?label,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationStoreId: pulumi.decodeInput(
        map['configurationStoreId'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
    );
  }
}

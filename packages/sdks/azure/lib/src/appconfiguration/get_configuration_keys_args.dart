// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appconfiguration_get_configuration_keys_get_configuration_keys_args_doc}
/// Arguments for getConfigurationKeys.
/// {@endtemplate}
/// {@macro pulumi_appconfiguration_get_configuration_keys_get_configuration_keys_args_doc}
class const GetConfigurationKeysArgs({
  /// Specifies the id of the App Configuration.
  required final pulumi.Input<String> configurationStoreId,

  /// The name of the App Configuration Keys to look up.
  final pulumi.Input<String?>? key,

  /// The label of the App Configuration Keys tp look up.
  final pulumi.Input<String?>? label,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationStoreId': configurationStoreId,
      'key': ?key,
      'label': ?label,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationStoreId: pulumi.decodeInput(
        map['configurationStoreId'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
    );
  }
}

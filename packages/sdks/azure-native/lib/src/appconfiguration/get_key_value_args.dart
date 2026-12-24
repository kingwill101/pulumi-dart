// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appconfiguration_get_key_value_args_doc}
/// Arguments for getKeyValue.
/// {@endtemplate}
/// {@macro pulumi_appconfiguration_get_key_value_args_doc}
class const GetKeyValueArgs({
  /// The name of the configuration store.
  required final pulumi.Input<String> configStoreName,

  /// Identifier of key and label combination. Key and label are joined by $ character. Label is optional.
  required final pulumi.Input<String> keyValueName,

  /// The name of the resource group to which the container registry belongs.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configStoreName': configStoreName,
      'keyValueName': keyValueName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configStoreName: pulumi.decodeInput(
        map['configStoreName'],
        pulumi.decodeString,
      ),
      keyValueName: pulumi.decodeInput(
        map['keyValueName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

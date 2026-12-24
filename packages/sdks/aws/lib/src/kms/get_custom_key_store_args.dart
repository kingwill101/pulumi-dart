// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kms_get_custom_key_store_get_custom_key_store_args_doc}
/// Arguments for getCustomKeyStore.
/// {@endtemplate}
/// {@macro pulumi_kms_get_custom_key_store_get_custom_key_store_args_doc}
class const GetCustomKeyStoreArgs({
  /// ID for the custom key store.
  final pulumi.Input<String?>? customKeyStoreId,

  /// User-specified friendly name for the custom key store.
  final pulumi.Input<String?>? customKeyStoreName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customKeyStoreId': ?customKeyStoreId,
      'customKeyStoreName': ?customKeyStoreName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customKeyStoreId: pulumi.decodeOptionalInput(
        map['customKeyStoreId'],
        pulumi.decodeString,
      ),
      customKeyStoreName: pulumi.decodeOptionalInput(
        map['customKeyStoreName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}

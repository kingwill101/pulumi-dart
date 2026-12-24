// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_access_key_configuration_get_zero_trust_access_key_configuration_args_doc}
/// Arguments for getZeroTrustAccessKeyConfiguration.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_access_key_configuration_get_zero_trust_access_key_configuration_args_doc}
class const GetZeroTrustAccessKeyConfigurationArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_access_keys_configuration_access_keys_configuration_args_doc}
/// The set of arguments for AccessKeysConfiguration.
/// {@endtemplate}
/// {@macro pulumi_index_access_keys_configuration_access_keys_configuration_args_doc}
class const AccessKeysConfigurationArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// The number of days between key rotations.
  required final pulumi.Input<double> keyRotationIntervalDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'keyRotationIntervalDays': keyRotationIntervalDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      keyRotationIntervalDays: pulumi.decodeInput(
        map['keyRotationIntervalDays'],
        pulumi.decodeNumber,
      ),
    );
  }
}

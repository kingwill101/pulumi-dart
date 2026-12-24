// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'binary_authorization_evaluation_mode.dart';

/// Configuration for Binary Authorization.
class const BinaryAuthorization({
  /// This field is deprecated. Leave this unset and instead configure BinaryAuthorization using evaluation_mode. If evaluation_mode is set to anything other than EVALUATION_MODE_UNSPECIFIED, this field is ignored.
  final pulumi.Input<bool?>? enabled,

  /// Mode of operation for binauthz policy evaluation. If unspecified, defaults to DISABLED.
  final pulumi.Input<BinaryAuthorizationEvaluationMode?>? evaluationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'evaluationMode':
          ?pulumi.Input.mapOptionalInputValue<
            BinaryAuthorizationEvaluationMode,
            String
          >(evaluationMode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      evaluationMode: pulumi.decodeEnumOptionalInput(
        map['evaluationMode'],
        BinaryAuthorizationEvaluationMode.fromValue,
      ),
    );
  }
}

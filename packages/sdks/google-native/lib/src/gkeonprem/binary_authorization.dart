// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'binary_authorization_evaluation_mode.dart';

/// Configuration for Binary Authorization.
class const BinaryAuthorization({
  /// Mode of operation for binauthz policy evaluation. If unspecified, defaults to DISABLED.
  final pulumi.Input<BinaryAuthorizationEvaluationMode?>? evaluationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluationMode':
          ?pulumi.Input.mapOptionalInputValue<
            BinaryAuthorizationEvaluationMode,
            String
          >(evaluationMode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluationMode: pulumi.decodeEnumOptionalInput(
        map['evaluationMode'],
        BinaryAuthorizationEvaluationMode.fromValue,
      ),
    );
  }
}

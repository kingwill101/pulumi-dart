// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigateway_usage_plan_key_usage_plan_key_args_doc}
/// The set of arguments for UsagePlanKey.
/// {@endtemplate}
/// {@macro pulumi_apigateway_usage_plan_key_usage_plan_key_args_doc}
class const UsagePlanKeyArgs({
  /// Identifier of the API key resource.
  required final pulumi.Input<String> keyId,

  /// Type of the API key resource. Currently, the valid key type is API_KEY.
  required final pulumi.Input<String> keyType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the usage plan resource representing to associate the key to.
  required final pulumi.Input<String> usagePlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyId': keyId,
      'keyType': keyType,
      'region': ?region,
      'usagePlanId': usagePlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString),
      keyType: pulumi.decodeInput(map['keyType'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      usagePlanId: pulumi.decodeInput(map['usagePlanId'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering BaiduChannel resources.
class const BaiduChannelState({
  /// Platform credential API key from Baidu.
  final pulumi.Input<String?>? apiKey,

  /// Application ID.
  final pulumi.Input<String?>? applicationId,

  /// Whether to enable the channel. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Platform credential Secret key from Baidu.
  final pulumi.Input<String?>? secretKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'applicationId': ?applicationId,
      'enabled': ?enabled,
      'region': ?region,
      'secretKey': ?secretKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secretKey: pulumi.decodeOptionalInput(
        map['secretKey'],
        pulumi.decodeString,
      ),
    );
  }
}

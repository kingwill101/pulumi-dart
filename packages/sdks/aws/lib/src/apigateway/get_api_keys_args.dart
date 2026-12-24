// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigateway_get_api_keys_get_api_keys_args_doc}
/// Arguments for getApiKeys.
/// {@endtemplate}
/// {@macro pulumi_apigateway_get_api_keys_get_api_keys_args_doc}
class const GetApiKeysArgs({
  /// Amazon Web Services Marketplace customer identifier, when integrating with the Amazon Web Services SaaS Marketplace.
  final pulumi.Input<String?>? customerId,

  /// Set this value to `true` if you wish the result contains the key value. Defaults to `false`.
  final pulumi.Input<bool?>? includeValues,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerId': ?customerId,
      'includeValues': ?includeValues,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerId: pulumi.decodeOptionalInput(
        map['customerId'],
        pulumi.decodeString,
      ),
      includeValues: pulumi.decodeOptionalInput(
        map['includeValues'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}

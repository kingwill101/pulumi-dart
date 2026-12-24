// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_api_product_args_doc}
/// Arguments for getApiProduct.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_api_product_args_doc}
class const GetApiProductArgs({
  required final pulumi.Input<String> apiproductId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiproductId': apiproductId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiproductId: pulumi.decodeInput(
        map['apiproductId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}

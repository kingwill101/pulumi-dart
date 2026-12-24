// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iap_v1_get_brand_args_doc}
/// Arguments for getBrand.
/// {@endtemplate}
/// {@macro pulumi_iap_v1_get_brand_args_doc}
class const GetBrandArgs({
  required final pulumi.Input<String> brandId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'brandId': brandId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      brandId: pulumi.decodeInput(map['brandId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}

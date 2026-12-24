// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudfront_get_distribution_get_distribution_args_doc}
/// Arguments for getDistribution.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_get_distribution_get_distribution_args_doc}
class const GetDistributionArgs({
  /// Identifier for the distribution. For example: `EDFDVBD632BHDS5`.
  required final pulumi.Input<String> id,
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'tags': ?tags};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudfront_get_log_delivery_canonical_user_id_get_log_delivery_canonical_user_id_args_doc}
/// Arguments for getLogDeliveryCanonicalUserId.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_get_log_delivery_canonical_user_id_get_log_delivery_canonical_user_id_args_doc}
class const GetLogDeliveryCanonicalUserIdArgs({
  /// Name of the Region whose canonical user ID is desired. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}

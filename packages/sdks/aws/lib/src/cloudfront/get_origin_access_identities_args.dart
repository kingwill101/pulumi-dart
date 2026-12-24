// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudfront_get_origin_access_identities_get_origin_access_identities_args_doc}
/// Arguments for getOriginAccessIdentities.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_get_origin_access_identities_get_origin_access_identities_args_doc}
class const GetOriginAccessIdentitiesArgs({
  /// Filter origin access identities by comment.
  final pulumi.Input<List<String>?>? comments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'comments': ?comments};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comments: pulumi.decodeOptionalInput(
        map['comments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

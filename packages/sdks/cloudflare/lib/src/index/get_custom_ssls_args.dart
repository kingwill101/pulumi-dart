// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_custom_ssls_get_custom_ssls_args_doc}
/// Arguments for getCustomSsls.
/// {@endtemplate}
/// {@macro pulumi_index_get_custom_ssls_get_custom_ssls_args_doc}
class const GetCustomSslsArgs({
  /// Whether to match all search requirements or at least one (any).
  /// Available values: "any", "all".
  final pulumi.Input<String?>? match,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Status of the zone's custom SSL.
  /// Available values: "active", "expired", "deleted", "pending", "initializing".
  final pulumi.Input<String?>? status,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'match': ?match,
      'maxItems': ?maxItems,
      'status': ?status,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      match: pulumi.decodeOptionalInput(map['match'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cfg_aggregate_authorization_aggregate_authorization_args_doc}
/// The set of arguments for AggregateAuthorization.
/// {@endtemplate}
/// {@macro pulumi_cfg_aggregate_authorization_aggregate_authorization_args_doc}
class const AggregateAuthorizationArgs({
  /// Account ID.
  required final pulumi.Input<String> accountId,

  /// The region authorized to collect aggregated data. Exactly one of `authorizedAwsRegion` or `region` is required.
  final pulumi.Input<String?>? authorizedAwsRegion,

  /// The region authorized to collect aggregated data. Use `authorizedAwsRegion` instead. Exactly one of `authorizedAwsRegion` or `region` is required.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'authorizedAwsRegion': ?authorizedAwsRegion,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      authorizedAwsRegion: pulumi.decodeOptionalInput(
        map['authorizedAwsRegion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

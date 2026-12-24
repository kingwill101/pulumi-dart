// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_elasticache_get_service_updates_get_service_updates_args_doc}
/// Arguments for getServiceUpdates.
/// {@endtemplate}
/// {@macro pulumi_elasticache_get_service_updates_get_service_updates_args_doc}
class const GetServiceUpdatesArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Set of one or more Service Update statuses. Elements must be one of `available`, `cancelled`, or `expired`.
  final pulumi.Input<List<String>?>? statuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region, 'statuses': ?statuses};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

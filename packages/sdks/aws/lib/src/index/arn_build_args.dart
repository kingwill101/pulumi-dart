// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_arn_build_arn_build_args_doc}
/// Arguments for arnBuild.
/// {@endtemplate}
/// {@macro pulumi_index_arn_build_arn_build_args_doc}
class const ArnBuildArgs({
  /// AWS account identifier
  required final pulumi.Input<String> accountId,

  /// Partition in which the resource is located
  required final pulumi.Input<String> partition,

  /// Region code
  required final pulumi.Input<String> region,

  /// Resource section, typically composed of a resource type and identifier
  required final pulumi.Input<String> resource,

  /// Service namespace
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'partition': partition,
      'region': region,
      'resource': resource,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      partition: pulumi.decodeInput(map['partition'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      resource: pulumi.decodeInput(map['resource'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}

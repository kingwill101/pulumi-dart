// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_recovery_readiness_readiness_check_readiness_check_args_doc}
/// The set of arguments for ReadinessCheck.
/// {@endtemplate}
/// {@macro pulumi_route53_recovery_readiness_readiness_check_readiness_check_args_doc}
class const ReadinessCheckArgs({
  /// Unique name describing the readiness check.
  required final pulumi.Input<String> readinessCheckName,

  /// Name describing the resource set that will be monitored for readiness.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> resourceSetName,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'readinessCheckName': readinessCheckName,
      'resourceSetName': resourceSetName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      readinessCheckName: pulumi.decodeInput(
        map['readinessCheckName'],
        pulumi.decodeString,
      ),
      resourceSetName: pulumi.decodeInput(
        map['resourceSetName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

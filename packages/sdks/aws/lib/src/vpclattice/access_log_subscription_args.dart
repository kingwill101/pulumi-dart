// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vpclattice_access_log_subscription_access_log_subscription_args_doc}
/// The set of arguments for AccessLogSubscription.
/// {@endtemplate}
/// {@macro pulumi_vpclattice_access_log_subscription_access_log_subscription_args_doc}
class const AccessLogSubscriptionArgs({
  /// ARN of the log destination.
  required final pulumi.Input<String> destinationArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID or Amazon Resource Identifier (ARN) of the service network or service. You must use the ARN if the resources specified in the operation are in different accounts.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> resourceIdentifier,

  /// Type of log that monitors your Amazon VPC Lattice service networks. Valid values are: `SERVICE`, `RESOURCE`. Defaults to `SERVICE`.
  final pulumi.Input<String?>? serviceNetworkLogType,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationArn': destinationArn,
      'region': ?region,
      'resourceIdentifier': resourceIdentifier,
      'serviceNetworkLogType': ?serviceNetworkLogType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationArn: pulumi.decodeInput(
        map['destinationArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceIdentifier: pulumi.decodeInput(
        map['resourceIdentifier'],
        pulumi.decodeString,
      ),
      serviceNetworkLogType: pulumi.decodeOptionalInput(
        map['serviceNetworkLogType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

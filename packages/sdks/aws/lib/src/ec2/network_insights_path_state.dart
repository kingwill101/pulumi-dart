// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_path_filter_at_destination.dart';
import 'network_insights_path_filter_at_source.dart';

/// Input properties used for looking up and filtering NetworkInsightsPath resources.
class const NetworkInsightsPathState({
  /// ARN of the Network Insights Path.
  final pulumi.Input<String?>? arn,

  /// ID or ARN of the resource which is the destination of the path. Can be an Instance, Internet Gateway, Network Interface, Transit Gateway, VPC Endpoint, VPC Peering Connection or VPN Gateway. If the resource is in another account, you must specify an ARN. Either the `destination` argument or the `destinationAddress` argument in the `filterAtSource` block must be specified.
  final pulumi.Input<String?>? destination,

  /// ARN of the destination.
  final pulumi.Input<String?>? destinationArn,

  /// IP address of the destination resource.
  final pulumi.Input<String?>? destinationIp,

  /// Destination port to analyze access to.
  final pulumi.Input<int?>? destinationPort,

  /// Scopes the analysis to network paths that match specific filters at the destination. If you specify this parameter, you can't specify `destinationIp`. See below for details. Note that Terraform performs drift detection on this argument only when the value is provided.
  final pulumi.Input<NetworkInsightsPathFilterAtDestination?>?
  filterAtDestination,

  /// Scopes the analysis to network paths that match specific filters at the source. If you specify this parameter, you can't specify `sourceIp` or `destinationPort`. See below for details. Note that Terraform performs drift detection on this argument only when the value is provided.
  final pulumi.Input<NetworkInsightsPathFilterAtSource?>? filterAtSource,

  /// Protocol to use for analysis. Valid options are `tcp` or `udp`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? protocol,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID or ARN of the resource which is the source of the path. Can be an Instance, Internet Gateway, Network Interface, Transit Gateway, VPC Endpoint, VPC Peering Connection or VPN Gateway. If the resource is in another account, you must specify an ARN.
  final pulumi.Input<String?>? source,

  /// ARN of the source.
  final pulumi.Input<String?>? sourceArn,

  /// IP address of the source resource.
  final pulumi.Input<String?>? sourceIp,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'destination': ?destination,
      'destinationArn': ?destinationArn,
      'destinationIp': ?destinationIp,
      'destinationPort': ?destinationPort,
      'filterAtDestination':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInsightsPathFilterAtDestination,
            Map<String, dynamic>
          >(filterAtDestination, (value) => value.toMap()),
      'filterAtSource':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInsightsPathFilterAtSource,
            Map<String, dynamic>
          >(filterAtSource, (value) => value.toMap()),
      'protocol': ?protocol,
      'region': ?region,
      'source': ?source,
      'sourceArn': ?sourceArn,
      'sourceIp': ?sourceIp,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      destinationArn: pulumi.decodeOptionalInput(
        map['destinationArn'],
        pulumi.decodeString,
      ),
      destinationIp: pulumi.decodeOptionalInput(
        map['destinationIp'],
        pulumi.decodeString,
      ),
      destinationPort: pulumi.decodeOptionalInput(
        map['destinationPort'],
        pulumi.decodeInt,
      ),
      filterAtDestination: pulumi.decodeOptionalObjectInput(
        map['filterAtDestination'],
        NetworkInsightsPathFilterAtDestination.fromMap,
      ),
      filterAtSource: pulumi.decodeOptionalObjectInput(
        map['filterAtSource'],
        NetworkInsightsPathFilterAtSource.fromMap,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      sourceArn: pulumi.decodeOptionalInput(
        map['sourceArn'],
        pulumi.decodeString,
      ),
      sourceIp: pulumi.decodeOptionalInput(
        map['sourceIp'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

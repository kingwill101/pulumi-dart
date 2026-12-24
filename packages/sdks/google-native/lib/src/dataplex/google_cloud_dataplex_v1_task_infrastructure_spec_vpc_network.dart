// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cloud VPC Network used to run the infrastructure.
class const GoogleCloudDataplexV1TaskInfrastructureSpecVpcNetwork({
  /// Optional. The Cloud VPC network in which the job is run. By default, the Cloud VPC network named Default within the project is used.
  final pulumi.Input<String?>? network,

  /// Optional. List of network tags to apply to the job.
  final pulumi.Input<List<String>?>? networkTags,

  /// Optional. The Cloud VPC sub-network in which the job is run.
  final pulumi.Input<String?>? subNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'network': ?network,
      'networkTags': ?networkTags,
      'subNetwork': ?subNetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      networkTags: pulumi.decodeOptionalInput(
        map['networkTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subNetwork: pulumi.decodeOptionalInput(
        map['subNetwork'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_response_networkmanagement_v1beta1.dart';
import 'probing_details_response_networkmanagement_v1beta1.dart';
import 'reachability_details_response_networkmanagement_v1beta1.dart';

/// Result data returned by getConnectivityTest.
class const GetConnectivityTestNetworkmanagementV1beta1Result({
  /// The time the test was created.
  final String? createTime,

  /// The user-supplied description of the Connectivity Test. Maximum of 512 characters.
  final String? description,

  /// Destination specification of the Connectivity Test. You can use a combination of destination IP address, Compute Engine VM instance, or VPC network to uniquely identify the destination location. Even if the destination IP address is not unique, the source IP location is unique. Usually, the analysis can infer the destination endpoint from route information. If the destination you specify is a VM instance and the instance has multiple network interfaces, then you must also specify either a destination IP address or VPC network to identify the destination interface. A reachability analysis proceeds even if the destination location is ambiguous. However, the result can include endpoints that you don't intend to test.
  final EndpointResponseNetworkmanagementV1beta1? destination,

  /// The display name of a Connectivity Test.
  final String? displayName,

  /// Resource labels to represent user-provided metadata.
  final Map<String, String>? labels,

  /// Unique name of the resource using the form: `projects/{project_id}/locations/global/connectivityTests/{test}`
  final String? name,

  /// The probing details of this test from the latest run, present for applicable tests only. The details are updated when creating a new test, updating an existing test, or triggering a one-time rerun of an existing test.
  final ProbingDetailsResponseNetworkmanagementV1beta1? probingDetails,

  /// IP Protocol of the test. When not provided, "TCP" is assumed.
  final String? protocol,

  /// The reachability details of this test from the latest run. The details are updated when creating a new test, updating an existing test, or triggering a one-time rerun of an existing test.
  final ReachabilityDetailsResponseNetworkmanagementV1beta1?
  reachabilityDetails,

  /// Other projects that may be relevant for reachability analysis. This is applicable to scenarios where a test can cross project boundaries.
  final List<String>? relatedProjects,

  /// Source specification of the Connectivity Test. You can use a combination of source IP address, virtual machine (VM) instance, or Compute Engine network to uniquely identify the source location. Examples: If the source IP address is an internal IP address within a Google Cloud Virtual Private Cloud (VPC) network, then you must also specify the VPC network. Otherwise, specify the VM instance, which already contains its internal IP address and VPC network information. If the source of the test is within an on-premises network, then you must provide the destination VPC network. If the source endpoint is a Compute Engine VM instance with multiple network interfaces, the instance itself is not sufficient to identify the endpoint. So, you must also specify the source IP address or VPC network. A reachability analysis proceeds even if the source location is ambiguous. However, the test result may include endpoints that you don't intend to test.
  final EndpointResponseNetworkmanagementV1beta1? source,

  /// The time the test's configuration was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'destination': ?destination?.toMap(),
      'displayName': ?displayName,
      'labels': ?labels,
      'name': ?name,
      'probingDetails': ?probingDetails?.toMap(),
      'protocol': ?protocol,
      'reachabilityDetails': ?reachabilityDetails?.toMap(),
      'relatedProjects': ?relatedProjects,
      'source': ?source?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeNullableObject(
        map['destination'],
        EndpointResponseNetworkmanagementV1beta1.fromMap,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      probingDetails: pulumi.decodeNullableObject(
        map['probingDetails'],
        ProbingDetailsResponseNetworkmanagementV1beta1.fromMap,
      ),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      reachabilityDetails: pulumi.decodeNullableObject(
        map['reachabilityDetails'],
        ReachabilityDetailsResponseNetworkmanagementV1beta1.fromMap,
      ),
      relatedProjects: pulumi.decodeOptional(
        map['relatedProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      source: pulumi.decodeNullableObject(
        map['source'],
        EndpointResponseNetworkmanagementV1beta1.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}

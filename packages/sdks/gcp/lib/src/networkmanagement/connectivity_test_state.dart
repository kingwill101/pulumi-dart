// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connectivity_test_destination.dart';
import 'connectivity_test_source.dart';

/// Input properties used for looking up and filtering ConnectivityTest resources.
class const ConnectivityTestState({
  /// Whether the analysis should skip firewall checking. Default value is false.
  final pulumi.Input<bool?>? bypassFirewallChecks,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The user-supplied description of the Connectivity Test.
  /// Maximum of 512 characters.
  final pulumi.Input<String?>? description,

  /// Required. Destination specification of the Connectivity Test.
  /// You can use a combination of destination IP address, URI of a supported
  /// endpoint, project ID, or VPC network to identify the destination location.
  /// Reachability analysis proceeds even if the destination location is
  /// ambiguous. However, the test result might include endpoints or use a
  /// destination that you don't intend to test.
  /// Structure is documented below.
  final pulumi.Input<ConnectivityTestDestination?>? destination,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Resource labels to represent user-provided metadata.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Unique name for the connectivity test.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// IP Protocol of the test. When not provided, "TCP" is assumed.
  final pulumi.Input<String?>? protocol,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Other projects that may be relevant for reachability analysis.
  /// This is applicable to scenarios where a test can cross project
  /// boundaries.
  final pulumi.Input<List<String>?>? relatedProjects,

  /// Whether run analysis for the return path from destination to source.
  /// Default value is false.
  final pulumi.Input<bool?>? roundTrip,

  /// Required. Source specification of the Connectivity Test.
  /// You can use a combination of source IP address, URI of a supported
  /// endpoint, project ID, or VPC network to identify the source location.
  /// Reachability analysis might proceed even if the source location is
  /// ambiguous. However, the test result might include endpoints or use a source
  /// that you don't intend to test.
  /// Structure is documented below.
  final pulumi.Input<ConnectivityTestSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypassFirewallChecks': ?bypassFirewallChecks,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectivityTestDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'effectiveLabels': ?effectiveLabels,
      'labels': ?labels,
      'name': ?name,
      'project': ?project,
      'protocol': ?protocol,
      'pulumiLabels': ?pulumiLabels,
      'relatedProjects': ?relatedProjects,
      'roundTrip': ?roundTrip,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectivityTestSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypassFirewallChecks: pulumi.decodeOptionalInput(
        map['bypassFirewallChecks'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeOptionalObjectInput(
        map['destination'],
        ConnectivityTestDestination.fromMap,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      relatedProjects: pulumi.decodeOptionalInput(
        map['relatedProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roundTrip: pulumi.decodeOptionalInput(
        map['roundTrip'],
        pulumi.decodeBool,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        ConnectivityTestSource.fromMap,
      ),
    );
  }
}

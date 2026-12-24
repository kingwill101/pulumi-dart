// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connectivity_tests_connectivity_test_destination.dart';
import 'get_connectivity_tests_connectivity_test_source.dart';

class const GetConnectivityTestsConnectivityTest({
  /// Whether the analysis should skip firewall checking.
  required final pulumi.Input<bool> bypassFirewallChecks,

  /// Whether Terraform will be prevented from destroying the instance. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'terraform apply' would delete the instance,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  required final pulumi.Input<String> deletionPolicy,

  /// The user-supplied description of the Connectivity Test.
  required final pulumi.Input<String> description,

  /// Destination specification of the Connectivity Test.
  /// Structure is documented below.
  required final pulumi.Input<
    List<GetConnectivityTestsConnectivityTestDestination>
  >
  destinations,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services.
  required final pulumi.Input<Map<String, String>> effectiveLabels,

  /// Resource labels to represent user-provided metadata.
  required final pulumi.Input<Map<String, String>> labels,

  /// Unique name for the connectivity test.
  required final pulumi.Input<String> name,

  /// The ID of the project.
  required final pulumi.Input<String> project,

  /// IP Protocol of the test.
  required final pulumi.Input<String> protocol,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  required final pulumi.Input<Map<String, String>> pulumiLabels,

  /// Other projects that may be relevant for reachability analysis.
  required final pulumi.Input<List<String>> relatedProjects,

  /// Whether run analysis for the return path from destination to source.
  required final pulumi.Input<bool> roundTrip,

  /// Source specification of the Connectivity Test.
  /// Structure is documented below.
  required final pulumi.Input<List<GetConnectivityTestsConnectivityTestSource>>
  sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypassFirewallChecks': bypassFirewallChecks,
      'deletionPolicy': deletionPolicy,
      'description': description,
      'destinations':
          pulumi.Input.mapInputValue<
            List<GetConnectivityTestsConnectivityTestDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  GetConnectivityTestsConnectivityTestDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'effectiveLabels': effectiveLabels,
      'labels': labels,
      'name': name,
      'project': project,
      'protocol': protocol,
      'pulumiLabels': pulumiLabels,
      'relatedProjects': relatedProjects,
      'roundTrip': roundTrip,
      'sources':
          pulumi.Input.mapInputValue<
            List<GetConnectivityTestsConnectivityTestSource>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  GetConnectivityTestsConnectivityTestSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypassFirewallChecks: pulumi.decodeInput(
        map['bypassFirewallChecks'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectivityTestsConnectivityTestDestination.fromMap,
        ),
      ),
      effectiveLabels: pulumi.decodeInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      relatedProjects: pulumi.decodeInput(
        map['relatedProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roundTrip: pulumi.decodeInput(map['roundTrip'], pulumi.decodeBool),
      sources: pulumi.decodeInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectivityTestsConnectivityTestSource.fromMap,
        ),
      ),
    );
  }
}

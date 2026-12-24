// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managedidentities_v1alpha1_peering_managedidentities_v1alpha1_args_doc}
/// The set of arguments for Peering.
/// {@endtemplate}
/// {@macro pulumi_managedidentities_v1alpha1_peering_managedidentities_v1alpha1_args_doc}
class const PeeringManagedidentitiesV1alpha1Args({
  /// The full names of the Google Compute Engine [networks](/compute/docs/networks-and-firewalls#networks) to which the instance is connected. Caller needs to make sure that CIDR subnets do not overlap between networks, else peering creation will fail.
  required final pulumi.Input<String> authorizedNetwork,

  /// Full domain resource path for the Managed AD Domain involved in peering. The resource path should be in the form: `projects/{project_id}/locations/global/domains/{domain_name}`
  required final pulumi.Input<String> domainResource,

  /// Optional. Resource labels to represent user provided metadata.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Required. Peering Id, unique name to identify peering.
  required final pulumi.Input<String> peeringId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedNetwork': authorizedNetwork,
      'domainResource': domainResource,
      'labels': ?labels,
      'peeringId': peeringId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizedNetwork: pulumi.decodeInput(
        map['authorizedNetwork'],
        pulumi.decodeString,
      ),
      domainResource: pulumi.decodeInput(
        map['domainResource'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      peeringId: pulumi.decodeInput(map['peeringId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multicast_domain_activation_traffic_spec.dart';

/// {@template pulumi_networkservices_multicast_domain_activation_multicast_domain_activation_args_doc}
/// The set of arguments for MulticastDomainActivation.
/// {@endtemplate}
/// {@macro pulumi_networkservices_multicast_domain_activation_multicast_domain_activation_args_doc}
class const MulticastDomainActivationArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional text description of the multicast domain activation.
  final pulumi.Input<String?>? description,

  /// Option to allow disabling placement policy for multicast infrastructure.
  /// Only applicable if the activation is for a domain associating with a
  /// multicast domain group.
  final pulumi.Input<bool?>? disablePlacementPolicy,

  /// Labels as key-value pairs
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The resource name of the multicast domain to activate.
  /// Use the following format:
  /// `projects/*/locations/global/multicastDomains/*`.
  required final pulumi.Input<String> multicastDomain,

  /// A unique name for the multicast domain activation.
  /// The name is restricted to letters, numbers, and hyphen, with the first
  /// character a letter, and the last a letter or a number. The name must not
  /// exceed 48 characters.
  required final pulumi.Input<String> multicastDomainActivationId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Specifies the traffic volume and multicast group scale parameters that are
  /// used to set up multicast infrastructure for a multicast domain in a zone.
  /// Structure is documented below.
  final pulumi.Input<MulticastDomainActivationTrafficSpec?>? trafficSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'disablePlacementPolicy': ?disablePlacementPolicy,
      'labels': ?labels,
      'location': location,
      'multicastDomain': multicastDomain,
      'multicastDomainActivationId': multicastDomainActivationId,
      'project': ?project,
      'trafficSpec':
          ?pulumi.Input.mapOptionalInputValue<
            MulticastDomainActivationTrafficSpec,
            Map<String, dynamic>
          >(trafficSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disablePlacementPolicy: pulumi.decodeOptionalInput(
        map['disablePlacementPolicy'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      multicastDomain: pulumi.decodeInput(
        map['multicastDomain'],
        pulumi.decodeString,
      ),
      multicastDomainActivationId: pulumi.decodeInput(
        map['multicastDomainActivationId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      trafficSpec: pulumi.decodeOptionalObjectInput(
        map['trafficSpec'],
        MulticastDomainActivationTrafficSpec.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_endpoint_endpoint_settings.dart';
import 'firewall_endpoint_wildfire_settings.dart';

/// {@template pulumi_networksecurity_firewall_endpoint_firewall_endpoint_args_doc}
/// The set of arguments for FirewallEndpoint.
/// {@endtemplate}
/// {@macro pulumi_networksecurity_firewall_endpoint_firewall_endpoint_args_doc}
class const FirewallEndpointArgs({
  /// Project to charge for the deployed firewall endpoint.
  /// This field is required for organization-scoped endpoints.
  /// For project-scoped endpoints, it is optional but must match the
  /// endpoint's project if specified.
  final pulumi.Input<String?>? billingProjectId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Settings for the endpoint.
  /// Structure is documented below.
  final pulumi.Input<FirewallEndpointEndpointSettings?>? endpointSettings,

  /// A map of key/value label pairs to assign to the resource.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location (zone) of the firewall endpoint.
  required final pulumi.Input<String> location,

  /// The name of the firewall endpoint resource.
  final pulumi.Input<String?>? name,

  /// The name of the parent this firewall endpoint belongs to.
  /// Format: `organizations/{organization_id}` or `projects/{project_id}`.
  required final pulumi.Input<String> parent,

  /// Settings for WildFire analysis on the firewall endpoint.
  /// Structure is documented below.
  final pulumi.Input<FirewallEndpointWildfireSettings?>? wildfireSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingProjectId': ?billingProjectId,
      'deletionPolicy': ?deletionPolicy,
      'endpointSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallEndpointEndpointSettings,
            Map<String, dynamic>
          >(endpointSettings, (value) => value.toMap()),
      'labels': ?labels,
      'location': location,
      'name': ?name,
      'parent': parent,
      'wildfireSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallEndpointWildfireSettings,
            Map<String, dynamic>
          >(wildfireSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingProjectId: pulumi.decodeOptionalInput(
        map['billingProjectId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      endpointSettings: pulumi.decodeOptionalObjectInput(
        map['endpointSettings'],
        FirewallEndpointEndpointSettings.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      wildfireSettings: pulumi.decodeOptionalObjectInput(
        map['wildfireSettings'],
        FirewallEndpointWildfireSettings.fromMap,
      ),
    );
  }
}

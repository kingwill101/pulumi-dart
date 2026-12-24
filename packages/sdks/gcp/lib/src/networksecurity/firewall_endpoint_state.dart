// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_endpoint_endpoint_settings.dart';
import 'firewall_endpoint_wildfire_settings.dart';

/// Input properties used for looking up and filtering FirewallEndpoint resources.
class const FirewallEndpointState({
  /// List of networks that are associated with this endpoint in the local zone.
  /// This is a projection of the FirewallEndpointAssociations pointing at this
  /// endpoint. A network will only appear in this list after traffic routing is
  /// fully configured. Format: projects/{project}/global/networks/{name}.
  final pulumi.Input<List<String>?>? associatedNetworks,

  /// Project to charge for the deployed firewall endpoint.
  /// This field is required for organization-scoped endpoints.
  /// For project-scoped endpoints, it is optional but must match the
  /// endpoint's project if specified.
  final pulumi.Input<String?>? billingProjectId,

  /// Time the firewall endpoint was created in UTC.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Settings for the endpoint.
  /// Structure is documented below.
  final pulumi.Input<FirewallEndpointEndpointSettings?>? endpointSettings,

  /// A map of key/value label pairs to assign to the resource.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location (zone) of the firewall endpoint.
  final pulumi.Input<String?>? location,

  /// The name of the firewall endpoint resource.
  final pulumi.Input<String?>? name,

  /// The name of the parent this firewall endpoint belongs to.
  /// Format: `organizations/{organization_id}` or `projects/{project_id}`.
  final pulumi.Input<String?>? parent,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Whether reconciling is in progress, recommended per https://google.aip.dev/128.
  final pulumi.Input<bool?>? reconciling,

  /// Server-defined URL of this resource.
  final pulumi.Input<String?>? selfLink,

  /// The current state of the endpoint.
  final pulumi.Input<String?>? state,

  /// Time the firewall endpoint was updated in UTC.
  final pulumi.Input<String?>? updateTime,

  /// Settings for WildFire analysis on the firewall endpoint.
  /// Structure is documented below.
  final pulumi.Input<FirewallEndpointWildfireSettings?>? wildfireSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedNetworks': ?associatedNetworks,
      'billingProjectId': ?billingProjectId,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'endpointSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallEndpointEndpointSettings,
            Map<String, dynamic>
          >(endpointSettings, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'parent': ?parent,
      'pulumiLabels': ?pulumiLabels,
      'reconciling': ?reconciling,
      'selfLink': ?selfLink,
      'state': ?state,
      'updateTime': ?updateTime,
      'wildfireSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallEndpointWildfireSettings,
            Map<String, dynamic>
          >(wildfireSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedNetworks: pulumi.decodeOptionalInput(
        map['associatedNetworks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      billingProjectId: pulumi.decodeOptionalInput(
        map['billingProjectId'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      endpointSettings: pulumi.decodeOptionalObjectInput(
        map['endpointSettings'],
        FirewallEndpointEndpointSettings.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      reconciling: pulumi.decodeOptionalInput(
        map['reconciling'],
        pulumi.decodeBool,
      ),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      wildfireSettings: pulumi.decodeOptionalObjectInput(
        map['wildfireSettings'],
        FirewallEndpointWildfireSettings.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multicast_domain_connection_config.dart';
import 'multicast_domain_state.dart';
import 'multicast_domain_ull_multicast_domain.dart';

/// Input properties used for looking up and filtering MulticastDomain resources.
class const MulticastDomainNetworkservicesState({
  /// The resource name of the multicast admin VPC network.
  /// Use the following format:
  /// `projects/{project}/locations/global/networks/{network}`.
  final pulumi.Input<String?>? adminNetwork,

  /// VPC connectivity information.
  /// Structure is documented below.
  final pulumi.Input<MulticastDomainConnectionConfig?>? connectionConfig,

  /// The timestamp when the multicast domain was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional text description of the multicast domain.
  final pulumi.Input<String?>? description,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Labels as key-value pairs.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// The multicast domain group this domain should be associated with.
  /// Use the following format:
  /// `projects/{project}/locations/global/multicastDomainGroups/{multicast_domain_group}`.
  final pulumi.Input<String?>? multicastDomainGroup,

  /// A unique name for the multicast domain.
  /// The name is restricted to letters, numbers, and hyphen, with the first
  /// character a letter, and the last a letter or a number. The name must not
  /// exceed 48 characters.
  final pulumi.Input<String?>? multicastDomainId,

  /// Identifier. The resource name of the multicast domain.
  /// Use the following format:
  /// `projects/*/locations/global/multicastDomains/*`
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// (Output)
  /// The state of the multicast resource.
  /// Possible values:
  /// CREATING
  /// ACTIVE
  /// DELETING
  /// DELETE_FAILED
  /// UPDATING
  /// UPDATE_FAILED
  /// INACTIVE
  final pulumi.Input<List<MulticastDomainState>?>? states,

  /// Information for an Ultra-Low-Latency multicast domain.
  /// Structure is documented below.
  final pulumi.Input<MulticastDomainUllMulticastDomain?>? ullMulticastDomain,

  /// The Google-generated UUID for the resource. This value is
  /// unique across all multicast domain resources. If a domain is deleted and
  /// another with the same name is created, the new domain is assigned a
  /// different unique_id.
  final pulumi.Input<String?>? uniqueId,

  /// The timestamp when the multicast domain was most recently
  /// updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminNetwork': ?adminNetwork,
      'connectionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MulticastDomainConnectionConfig,
            Map<String, dynamic>
          >(connectionConfig, (value) => value.toMap()),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'labels': ?labels,
      'location': ?location,
      'multicastDomainGroup': ?multicastDomainGroup,
      'multicastDomainId': ?multicastDomainId,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'states':
          ?pulumi.Input.mapOptionalInputValue<
            List<MulticastDomainState>,
            List<Map<String, dynamic>>
          >(
            states,
            (value) =>
                pulumi.Input.encodeList<
                  MulticastDomainState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ullMulticastDomain':
          ?pulumi.Input.mapOptionalInputValue<
            MulticastDomainUllMulticastDomain,
            Map<String, dynamic>
          >(ullMulticastDomain, (value) => value.toMap()),
      'uniqueId': ?uniqueId,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminNetwork: pulumi.decodeOptionalInput(
        map['adminNetwork'],
        pulumi.decodeString,
      ),
      connectionConfig: pulumi.decodeOptionalObjectInput(
        map['connectionConfig'],
        MulticastDomainConnectionConfig.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      multicastDomainGroup: pulumi.decodeOptionalInput(
        map['multicastDomainGroup'],
        pulumi.decodeString,
      ),
      multicastDomainId: pulumi.decodeOptionalInput(
        map['multicastDomainId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      states: pulumi.decodeOptionalInput(
        map['states'],
        (value) => pulumi.decodeObjectList(value, MulticastDomainState.fromMap),
      ),
      ullMulticastDomain: pulumi.decodeOptionalObjectInput(
        map['ullMulticastDomain'],
        MulticastDomainUllMulticastDomain.fromMap,
      ),
      uniqueId: pulumi.decodeOptionalInput(
        map['uniqueId'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}

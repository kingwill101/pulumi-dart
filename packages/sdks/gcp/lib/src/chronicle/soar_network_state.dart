// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SoarNetwork resources.
class const SoarNetworkState({
  /// Subnet in CIDR format.
  final pulumi.Input<String?>? address,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// SoarNetwork name, limited to 4096 characters.
  final pulumi.Input<String?>? displayName,

  /// SoarNetwork associated logical environments.
  final pulumi.Input<String?>? environmentsJson,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? instance,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// Identifier. The resource name of the SoarNetwork.
  /// Format:
  /// projects/{project}/locations/{location}/instances/{instance}/soarNetworks/{soar_network}
  final pulumi.Input<String?>? name,

  /// SoarNetwork priority.
  final pulumi.Input<int?>? priority,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Id of the soarNetwork record.
  final pulumi.Input<String?>? soarNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'environmentsJson': ?environmentsJson,
      'instance': ?instance,
      'location': ?location,
      'name': ?name,
      'priority': ?priority,
      'project': ?project,
      'soarNetworkId': ?soarNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      environmentsJson: pulumi.decodeOptionalInput(
        map['environmentsJson'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      soarNetworkId: pulumi.decodeOptionalInput(
        map['soarNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}

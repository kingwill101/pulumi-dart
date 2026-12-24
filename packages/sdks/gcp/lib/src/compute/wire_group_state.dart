// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'wire_group_endpoint.dart';
import 'wire_group_topology.dart';
import 'wire_group_wire.dart';
import 'wire_group_wire_group_properties.dart';
import 'wire_group_wire_properties.dart';

/// Input properties used for looking up and filtering WireGroup resources.
class const WireGroupState({
  /// Indicates whether the wire group is administratively enabled.
  final pulumi.Input<bool?>? adminEnabled,

  /// Creation timestamp in RFC3339 text format.
  final pulumi.Input<String?>? creationTimestamp,

  /// Required cross site network to which wire group belongs.
  final pulumi.Input<String?>? crossSiteNetwork,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource. Provide this property when you create the resource.
  final pulumi.Input<String?>? description,

  /// Endpoints grouped by location, each mapping to interconnect configurations.
  /// Structure is documented below.
  final pulumi.Input<List<WireGroupEndpoint>?>? endpoints,

  /// Name of the resource. Provided by the client when the resource is created. The name must be
  /// 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters
  /// long and match the regular expression `a-z?` which means the first
  /// character must be a lowercase letter, and all following characters must be a dash,
  /// lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Topology details for the wire group configuration.
  /// Structure is documented below.
  final pulumi.Input<List<WireGroupTopology>?>? topologies,

  /// (Optional, Beta)
  /// Properties specific to the wire group.
  /// Structure is documented below.
  final pulumi.Input<WireGroupWireGroupProperties?>? wireGroupProperties,

  /// Default properties for wires within the group.
  /// Structure is documented below.
  final pulumi.Input<WireGroupWireProperties?>? wireProperties,

  /// The single/redundant wire(s) managed by the wire group.
  /// Structure is documented below.
  final pulumi.Input<List<WireGroupWire>?>? wires,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminEnabled': ?adminEnabled,
      'creationTimestamp': ?creationTimestamp,
      'crossSiteNetwork': ?crossSiteNetwork,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<WireGroupEndpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  WireGroupEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'project': ?project,
      'topologies':
          ?pulumi.Input.mapOptionalInputValue<
            List<WireGroupTopology>,
            List<Map<String, dynamic>>
          >(
            topologies,
            (value) =>
                pulumi.Input.encodeList<
                  WireGroupTopology,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'wireGroupProperties':
          ?pulumi.Input.mapOptionalInputValue<
            WireGroupWireGroupProperties,
            Map<String, dynamic>
          >(wireGroupProperties, (value) => value.toMap()),
      'wireProperties':
          ?pulumi.Input.mapOptionalInputValue<
            WireGroupWireProperties,
            Map<String, dynamic>
          >(wireProperties, (value) => value.toMap()),
      'wires':
          ?pulumi.Input.mapOptionalInputValue<
            List<WireGroupWire>,
            List<Map<String, dynamic>>
          >(
            wires,
            (value) =>
                pulumi.Input.encodeList<WireGroupWire, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminEnabled: pulumi.decodeOptionalInput(
        map['adminEnabled'],
        pulumi.decodeBool,
      ),
      creationTimestamp: pulumi.decodeOptionalInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      crossSiteNetwork: pulumi.decodeOptionalInput(
        map['crossSiteNetwork'],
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
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(value, WireGroupEndpoint.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      topologies: pulumi.decodeOptionalInput(
        map['topologies'],
        (value) => pulumi.decodeObjectList(value, WireGroupTopology.fromMap),
      ),
      wireGroupProperties: pulumi.decodeOptionalObjectInput(
        map['wireGroupProperties'],
        WireGroupWireGroupProperties.fromMap,
      ),
      wireProperties: pulumi.decodeOptionalObjectInput(
        map['wireProperties'],
        WireGroupWireProperties.fromMap,
      ),
      wires: pulumi.decodeOptionalInput(
        map['wires'],
        (value) => pulumi.decodeObjectList(value, WireGroupWire.fromMap),
      ),
    );
  }
}

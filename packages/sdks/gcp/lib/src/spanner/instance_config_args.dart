// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_config_replica.dart';

/// {@template pulumi_spanner_instance_config_instance_config_args_doc}
/// The set of arguments for InstanceConfig.
/// {@endtemplate}
/// {@macro pulumi_spanner_instance_config_instance_config_args_doc}
class const InstanceConfigArgs({
  /// Base configuration name, e.g. nam3, based on which this configuration is created.
  /// Only set for user managed configurations.
  /// baseConfig must refer to a configuration of type GOOGLE_MANAGED in the same project as this configuration.
  final pulumi.Input<String?>? baseConfig,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The name of this instance configuration as it appears in UIs.
  required final pulumi.Input<String> displayName,

  /// An object containing a list of "key": value pairs.
  /// Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// A unique identifier for the instance configuration. Values are of the
  /// form projects/&lt;project&gt;/instanceConfigs/[a-z][-a-z0-9]*
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The geographic placement of nodes in this instance configuration and their replication properties.
  /// Structure is documented below.
  required final pulumi.Input<List<InstanceConfigReplica>> replicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseConfig': ?baseConfig,
      'deletionPolicy': ?deletionPolicy,
      'displayName': displayName,
      'labels': ?labels,
      'name': ?name,
      'project': ?project,
      'replicas':
          pulumi.Input.mapInputValue<
            List<InstanceConfigReplica>,
            List<Map<String, dynamic>>
          >(
            replicas,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceConfigReplica,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseConfig: pulumi.decodeOptionalInput(
        map['baseConfig'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      replicas: pulumi.decodeInput(
        map['replicas'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceConfigReplica.fromMap),
      ),
    );
  }
}

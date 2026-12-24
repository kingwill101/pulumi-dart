// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bulk_per_instance_config_instance.dart';

/// {@template pulumi_compute_bulk_per_instance_config_bulk_per_instance_config_args_doc}
/// The set of arguments for BulkPerInstanceConfig.
/// {@endtemplate}
/// {@macro pulumi_compute_bulk_per_instance_config_bulk_per_instance_config_args_doc}
class const BulkPerInstanceConfigArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The instance group manager this instance config is part of.
  required final pulumi.Input<String> instanceGroupManager,

  /// The list of per-instance configs.
  /// Structure is documented below.
  final pulumi.Input<List<BulkPerInstanceConfigInstance>?>? instances,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Zone where the containing instance group manager is located
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'instanceGroupManager': instanceGroupManager,
      'instances':
          ?pulumi.Input.mapOptionalInputValue<
            List<BulkPerInstanceConfigInstance>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  BulkPerInstanceConfigInstance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      instanceGroupManager: pulumi.decodeInput(
        map['instanceGroupManager'],
        pulumi.decodeString,
      ),
      instances: pulumi.decodeOptionalInput(
        map['instances'],
        (value) => pulumi.decodeObjectList(
          value,
          BulkPerInstanceConfigInstance.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}

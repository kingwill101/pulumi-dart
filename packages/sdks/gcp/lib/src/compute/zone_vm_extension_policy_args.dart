// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_vm_extension_policy_extension_policy.dart';
import 'zone_vm_extension_policy_instance_selector.dart';

/// {@template pulumi_compute_zone_vm_extension_policy_zone_vm_extension_policy_args_doc}
/// The set of arguments for ZoneVmExtensionPolicy.
/// {@endtemplate}
/// {@macro pulumi_compute_zone_vm_extension_policy_zone_vm_extension_policy_args_doc}
class const ZoneVmExtensionPolicyArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// A map of extension names (for example, "ops-agent") to their corresponding policy configurations.
  /// Structure is documented below.
  required final pulumi.Input<List<ZoneVmExtensionPolicyExtensionPolicy>>
  extensionPolicies,

  /// Selectors to target VMs for this policy.
  /// Structure is documented below.
  final pulumi.Input<List<ZoneVmExtensionPolicyInstanceSelector>?>?
  instanceSelectors,

  /// Name of the resource. Provided by the client when the resource is created.
  final pulumi.Input<String?>? name,

  /// Priority of this policy.
  final pulumi.Input<int?>? priority,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Name of the zone for this request.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'extensionPolicies':
          pulumi.Input.mapInputValue<
            List<ZoneVmExtensionPolicyExtensionPolicy>,
            List<Map<String, dynamic>>
          >(
            extensionPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  ZoneVmExtensionPolicyExtensionPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceSelectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZoneVmExtensionPolicyInstanceSelector>,
            List<Map<String, dynamic>>
          >(
            instanceSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  ZoneVmExtensionPolicyInstanceSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'priority': ?priority,
      'project': ?project,
      'zone': zone,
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
      extensionPolicies: pulumi.decodeInput(
        map['extensionPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          ZoneVmExtensionPolicyExtensionPolicy.fromMap,
        ),
      ),
      instanceSelectors: pulumi.decodeOptionalInput(
        map['instanceSelectors'],
        (value) => pulumi.decodeObjectList(
          value,
          ZoneVmExtensionPolicyInstanceSelector.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}

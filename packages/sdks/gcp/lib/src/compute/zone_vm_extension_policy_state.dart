// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_vm_extension_policy_extension_policy.dart';
import 'zone_vm_extension_policy_instance_selector.dart';

/// Input properties used for looking up and filtering ZoneVmExtensionPolicy resources.
class const ZoneVmExtensionPolicyState({
  /// Creation timestamp in RFC3339 text format.
  final pulumi.Input<String?>? creationTimestamp,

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
  final pulumi.Input<List<ZoneVmExtensionPolicyExtensionPolicy>?>?
  extensionPolicies,

  /// Selectors to target VMs for this policy.
  /// Structure is documented below.
  final pulumi.Input<List<ZoneVmExtensionPolicyInstanceSelector>?>?
  instanceSelectors,

  /// Type of the resource.
  final pulumi.Input<String?>? kind,

  /// Indicates if this policy is managed by a global policy.
  final pulumi.Input<bool?>? managedByGlobal,

  /// Name of the resource. Provided by the client when the resource is created.
  final pulumi.Input<String?>? name,

  /// Priority of this policy.
  final pulumi.Input<int?>? priority,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Current state of the policy.
  final pulumi.Input<String?>? state,

  /// Name of the zone for this request.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'extensionPolicies':
          ?pulumi.Input.mapOptionalInputValue<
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
      'kind': ?kind,
      'managedByGlobal': ?managedByGlobal,
      'name': ?name,
      'priority': ?priority,
      'project': ?project,
      'state': ?state,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTimestamp: pulumi.decodeOptionalInput(
        map['creationTimestamp'],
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
      extensionPolicies: pulumi.decodeOptionalInput(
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
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      managedByGlobal: pulumi.decodeOptionalInput(
        map['managedByGlobal'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}

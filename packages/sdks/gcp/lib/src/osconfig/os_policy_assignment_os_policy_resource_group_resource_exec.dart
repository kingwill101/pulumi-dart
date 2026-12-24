// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_policy_assignment_os_policy_resource_group_resource_exec_enforce.dart';
import 'os_policy_assignment_os_policy_resource_group_resource_exec_validate.dart';

class const OsPolicyAssignmentOsPolicyResourceGroupResourceExec({
  /// What to run to bring this resource into the desired
  /// state. An exit code of 100 indicates "success", any other exit code
  /// indicates a failure running enforce. Structure is
  /// documented below.
  final pulumi.Input<
    OsPolicyAssignmentOsPolicyResourceGroupResourceExecEnforce?
  >?
  enforce,

  /// What to run to validate this resource is in the
  /// desired state. An exit code of 100 indicates "in desired state", and exit
  /// code of 101 indicates "not in desired state". Any other exit code indicates
  /// a failure running validate. Structure is
  /// documented below.
  required final pulumi.Input<
    OsPolicyAssignmentOsPolicyResourceGroupResourceExecValidate
  >
  validate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enforce':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourceExecEnforce,
            Map<String, dynamic>
          >(enforce, (value) => value.toMap()),
      'validate':
          pulumi.Input.mapInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourceExecValidate,
            Map<String, dynamic>
          >(validate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enforce: pulumi.decodeOptionalObjectInput(
        map['enforce'],
        OsPolicyAssignmentOsPolicyResourceGroupResourceExecEnforce.fromMap,
      ),
      validate: pulumi.decodeObjectInput(
        map['validate'],
        OsPolicyAssignmentOsPolicyResourceGroupResourceExecValidate.fromMap,
      ),
    );
  }
}

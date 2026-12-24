// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'addons_config_addons_config.dart';

/// {@template pulumi_apigee_addons_config_addons_config_args_doc}
/// The set of arguments for AddonsConfig.
/// {@endtemplate}
/// {@macro pulumi_apigee_addons_config_addons_config_args_doc}
class const AddonsConfigArgs({
  /// Addon configurations of the Apigee organization.
  /// Structure is documented below.
  final pulumi.Input<AddonsConfigAddonsConfig?>? addonsConfig,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Name of the Apigee organization.
  required final pulumi.Input<String> org,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AddonsConfigAddonsConfig,
            Map<String, dynamic>
          >(addonsConfig, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'org': org,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonsConfig: pulumi.decodeOptionalObjectInput(
        map['addonsConfig'],
        AddonsConfigAddonsConfig.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      org: pulumi.decodeInput(map['org'], pulumi.decodeString),
    );
  }
}

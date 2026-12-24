// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providers_terraform_config_args_doc}
/// Arguments for terraformConfig.
/// {@endtemplate}
/// {@macro pulumi_providers_terraform_config_args_doc}
class const TerraformConfigArgs({
  required final pulumi.Input<pulumi.ProviderResource> self,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'__self__': self};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      self: pulumi.decodeInput(
        map['__self__'],
        (value) => value as pulumi.ProviderResource,
      ),
    );
  }
}

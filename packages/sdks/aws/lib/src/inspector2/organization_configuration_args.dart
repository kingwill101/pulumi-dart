// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_configuration_auto_enable.dart';

/// {@template pulumi_inspector2_organization_configuration_organization_configuration_args_doc}
/// The set of arguments for OrganizationConfiguration.
/// {@endtemplate}
/// {@macro pulumi_inspector2_organization_configuration_organization_configuration_args_doc}
class const OrganizationConfigurationArgs({
  /// Configuration block for auto enabling. See below.
  required final pulumi.Input<OrganizationConfigurationAutoEnable> autoEnable,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoEnable':
          pulumi.Input.mapInputValue<
            OrganizationConfigurationAutoEnable,
            Map<String, dynamic>
          >(autoEnable, (value) => value.toMap()),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoEnable: pulumi.decodeObjectInput(
        map['autoEnable'],
        OrganizationConfigurationAutoEnable.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}

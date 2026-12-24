// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_configuration_auto_enable.dart';

/// Input properties used for looking up and filtering OrganizationConfiguration resources.
class const OrganizationConfigurationState({
  /// Configuration block for auto enabling. See below.
  final pulumi.Input<OrganizationConfigurationAutoEnable?>? autoEnable,

  /// Whether your configuration reached the max account limit.
  final pulumi.Input<bool?>? maxAccountLimitReached,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoEnable':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationConfigurationAutoEnable,
            Map<String, dynamic>
          >(autoEnable, (value) => value.toMap()),
      'maxAccountLimitReached': ?maxAccountLimitReached,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoEnable: pulumi.decodeOptionalObjectInput(
        map['autoEnable'],
        OrganizationConfigurationAutoEnable.fromMap,
      ),
      maxAccountLimitReached: pulumi.decodeOptionalInput(
        map['maxAccountLimitReached'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}

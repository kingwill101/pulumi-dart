// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_vdm_attributes_dashboard_attributes.dart';
import 'account_vdm_attributes_guardian_attributes.dart';

/// {@template pulumi_sesv2_account_vdm_attributes_account_vdm_attributes_args_doc}
/// The set of arguments for AccountVdmAttributes.
/// {@endtemplate}
/// {@macro pulumi_sesv2_account_vdm_attributes_account_vdm_attributes_args_doc}
class const AccountVdmAttributesArgs({
  /// Additional settings for your VDM configuration as applicable to the Dashboard.
  final pulumi.Input<AccountVdmAttributesDashboardAttributes?>?
  dashboardAttributes,

  /// Additional settings for your VDM configuration as applicable to the Guardian.
  final pulumi.Input<AccountVdmAttributesGuardianAttributes?>?
  guardianAttributes,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of your VDM configuration. Valid values: `ENABLED`, `DISABLED`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> vdmEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dashboardAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            AccountVdmAttributesDashboardAttributes,
            Map<String, dynamic>
          >(dashboardAttributes, (value) => value.toMap()),
      'guardianAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            AccountVdmAttributesGuardianAttributes,
            Map<String, dynamic>
          >(guardianAttributes, (value) => value.toMap()),
      'region': ?region,
      'vdmEnabled': vdmEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dashboardAttributes: pulumi.decodeOptionalObjectInput(
        map['dashboardAttributes'],
        AccountVdmAttributesDashboardAttributes.fromMap,
      ),
      guardianAttributes: pulumi.decodeOptionalObjectInput(
        map['guardianAttributes'],
        AccountVdmAttributesGuardianAttributes.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vdmEnabled: pulumi.decodeInput(map['vdmEnabled'], pulumi.decodeString),
    );
  }
}

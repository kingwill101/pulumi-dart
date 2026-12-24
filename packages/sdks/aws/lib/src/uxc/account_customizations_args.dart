// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_uxc_account_customizations_account_customizations_args_doc}
/// The set of arguments for AccountCustomizations.
/// {@endtemplate}
/// {@macro pulumi_uxc_account_customizations_account_customizations_args_doc}
class const AccountCustomizationsArgs({
  /// Color used to identify the account in the AWS Management Console. Valid values are `none`, `red`, `darkBlue`, `lightBlue`, `green`, `yellow`, `orange`, `pink`, `purple`, and `teal`. Defaults to `none`.
  final pulumi.Input<String?>? accountColor,

  /// Set of AWS region codes to display in the console. When omitted or empty, all regions are visible.
  final pulumi.Input<List<String>?>? visibleRegions,

  /// Set of AWS service identifiers to display in the console. When omitted or empty, all services are visible.
  final pulumi.Input<List<String>?>? visibleServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountColor': ?accountColor,
      'visibleRegions': ?visibleRegions,
      'visibleServices': ?visibleServices,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountColor: pulumi.decodeOptionalInput(
        map['accountColor'],
        pulumi.decodeString,
      ),
      visibleRegions: pulumi.decodeOptionalInput(
        map['visibleRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      visibleServices: pulumi.decodeOptionalInput(
        map['visibleServices'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

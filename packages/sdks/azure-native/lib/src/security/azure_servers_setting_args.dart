// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_azure_servers_setting_args_doc}
/// The set of arguments for AzureServersSetting.
/// {@endtemplate}
/// {@macro pulumi_security_azure_servers_setting_args_doc}
class const AzureServersSettingArgs({
  /// The kind of the server vulnerability assessments setting
  /// Expected value is 'AzureServersSetting'.
  required final pulumi.Input<String> kind,

  /// The selected vulnerability assessments provider on Azure servers in the defined scope.
  required final pulumi.Input<dynamic> selectedProvider,

  /// The kind of the server vulnerability assessments setting
  final pulumi.Input<String?>? settingKind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'selectedProvider': selectedProvider,
      'settingKind': ?settingKind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      selectedProvider: pulumi.decodeInput(
        map['selectedProvider'],
        (value) => value,
      ),
      settingKind: pulumi.decodeOptionalInput(
        map['settingKind'],
        pulumi.decodeString,
      ),
    );
  }
}

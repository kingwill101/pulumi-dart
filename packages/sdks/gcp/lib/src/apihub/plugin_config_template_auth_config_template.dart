// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plugin_config_template_auth_config_template_service_account.dart';

class const PluginConfigTemplateAuthConfigTemplate({
  /// Config for Google service account authentication.
  /// Structure is documented below.
  final pulumi.Input<PluginConfigTemplateAuthConfigTemplateServiceAccount?>?
  serviceAccount,

  /// The list of authentication types supported by the plugin.
  required final pulumi.Input<List<String>> supportedAuthTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceAccount':
          ?pulumi.Input.mapOptionalInputValue<
            PluginConfigTemplateAuthConfigTemplateServiceAccount,
            Map<String, dynamic>
          >(serviceAccount, (value) => value.toMap()),
      'supportedAuthTypes': supportedAuthTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceAccount: pulumi.decodeOptionalObjectInput(
        map['serviceAccount'],
        PluginConfigTemplateAuthConfigTemplateServiceAccount.fromMap,
      ),
      supportedAuthTypes: pulumi.decodeInput(
        map['supportedAuthTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

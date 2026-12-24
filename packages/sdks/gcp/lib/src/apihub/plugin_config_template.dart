// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plugin_config_template_additional_config_template.dart';
import 'plugin_config_template_auth_config_template.dart';

class const PluginConfigTemplate({
  /// The list of additional configuration variables for the plugin's
  /// configuration.
  /// Structure is documented below.
  final pulumi.Input<List<PluginConfigTemplateAdditionalConfigTemplate>?>?
  additionalConfigTemplates,

  /// AuthConfigTemplate represents the authentication template for a plugin.
  /// Structure is documented below.
  final pulumi.Input<PluginConfigTemplateAuthConfigTemplate?>?
  authConfigTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalConfigTemplates':
          ?pulumi.Input.mapOptionalInputValue<
            List<PluginConfigTemplateAdditionalConfigTemplate>,
            List<Map<String, dynamic>>
          >(
            additionalConfigTemplates,
            (value) =>
                pulumi.Input.encodeList<
                  PluginConfigTemplateAdditionalConfigTemplate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authConfigTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            PluginConfigTemplateAuthConfigTemplate,
            Map<String, dynamic>
          >(authConfigTemplate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalConfigTemplates: pulumi.decodeOptionalInput(
        map['additionalConfigTemplates'],
        (value) => pulumi.decodeObjectList(
          value,
          PluginConfigTemplateAdditionalConfigTemplate.fromMap,
        ),
      ),
      authConfigTemplate: pulumi.decodeOptionalObjectInput(
        map['authConfigTemplate'],
        PluginConfigTemplateAuthConfigTemplate.fromMap,
      ),
    );
  }
}

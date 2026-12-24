// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_core_portal_tenant_configuration_portal_tenant_configuration_args_doc}
/// The set of arguments for PortalTenantConfiguration.
/// {@endtemplate}
/// {@macro pulumi_core_portal_tenant_configuration_portal_tenant_configuration_args_doc}
class const PortalTenantConfigurationArgs({
  /// Is the private tile markdown storage which used to display custom dynamic and static content enabled?
  ///
  /// &gt; **Note:** When `privateMarkdownStorageEnforced` is set to `true`, only external storage configuration (URI) is allowed for Markdown tiles. Inline content configuration will be prohibited.
  required final pulumi.Input<bool> privateMarkdownStorageEnforced,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateMarkdownStorageEnforced': privateMarkdownStorageEnforced,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateMarkdownStorageEnforced: pulumi.decodeInput(
        map['privateMarkdownStorageEnforced'],
        pulumi.decodeBool,
      ),
    );
  }
}

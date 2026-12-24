// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PortalTenantConfiguration resources.
class const PortalTenantConfigurationState({
  /// Is the private tile markdown storage which used to display custom dynamic and static content enabled?
  ///
  /// &gt; **Note:** When `privateMarkdownStorageEnforced` is set to `true`, only external storage configuration (URI) is allowed for Markdown tiles. Inline content configuration will be prohibited.
  final pulumi.Input<bool?>? privateMarkdownStorageEnforced,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateMarkdownStorageEnforced': ?privateMarkdownStorageEnforced,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateMarkdownStorageEnforced: pulumi.decodeOptionalInput(
        map['privateMarkdownStorageEnforced'],
        pulumi.decodeBool,
      ),
    );
  }
}

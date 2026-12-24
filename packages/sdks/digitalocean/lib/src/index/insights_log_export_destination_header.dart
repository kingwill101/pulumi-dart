// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InsightsLogExportDestinationHeader({
  /// The header name (for example `Authorization` or `X-Scope-OrgID`).
  required final pulumi.Input<String> name,

  /// When `true`, the value is a credential and is never returned by the API.
  /// Defaults to `false`.
  ///
  /// &gt; On update, the provider always sends the full header list. Omitting headers that
  /// previously existed removes them, including secrets. Existing secret headers keep
  /// their stored value unless you change `value` in configuration.
  final pulumi.Input<bool?>? secret,

  /// Nested under each `header`; `true` when a secret value is stored.
  final pulumi.Input<bool?>? secretConfigured,

  /// The header value. **Sensitive.** Required on create for secret headers.
  /// On update, an empty value for an existing secret keeps the stored credential.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'secret': ?secret,
      'secretConfigured': ?secretConfigured,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeBool),
      secretConfigured: pulumi.decodeOptionalInput(
        map['secretConfigured'],
        pulumi.decodeBool,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}

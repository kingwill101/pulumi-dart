// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class InsightsLogExportDestinationHeader {
  /// The header name (for example `Authorization` or `X-Scope-OrgID`).
  final pulumi.Input<String> name;
  /// When `true`, the value is a credential and is never returned by the API.
  /// Defaults to `false`.
  ///
  /// &gt; On update, the provider always sends the full header list. Omitting headers that
  /// previously existed removes them, including secrets. Existing secret headers keep
  /// their stored value unless you change `value` in configuration.
  final pulumi.Input<bool?>? secret;
  /// Nested under each `header`; `true` when a secret value is stored.
  final pulumi.Input<bool?>? secretConfigured;
  /// The header value. **Sensitive.** Required on create for secret headers.
  /// On update, an empty value for an existing secret keeps the stored credential.
  final pulumi.Input<String?>? value;

  /// Creates a new [InsightsLogExportDestinationHeader].
  /// [name] The header name (for example `Authorization` or `X-Scope-OrgID`).
  /// [secret] When `true`, the value is a credential and is never returned by the API.
  /// [secretConfigured] Nested under each `header`; `true` when a secret value is stored.
  /// [value] The header value. **Sensitive.** Required on create for secret headers.
  const InsightsLogExportDestinationHeader({
    required this.name,
    this.secret,
    this.secretConfigured,
    this.value,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'secret': ?secret,
      'secretConfigured': ?secretConfigured,
      'value': ?value,
    };
  }

  factory InsightsLogExportDestinationHeader.fromMap(Map<String, dynamic> map) {
    return InsightsLogExportDestinationHeader(
      name: pulumi.Input.fromValue(map['name'] as String),
      secret: (() { final guardedValue = map['secret']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      secretConfigured: (() { final guardedValue = map['secretConfigured']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      value: (() { final guardedValue = map['value']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}

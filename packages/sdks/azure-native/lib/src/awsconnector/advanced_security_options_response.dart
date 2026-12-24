// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'samloptions_output_response.dart';

/// Definition of AdvancedSecurityOptions
class const AdvancedSecurityOptionsResponse({
  /// &lt;p&gt;Date and time when the migration period will be disabled. Only necessary when &lt;a href='https://docs.aws.amazon.com/opensearch-service/latest/developerguide/fgac.html#fgac-enabling-existing'&gt;enabling fine-grained access control on an existing domain&lt;/a&gt;.&lt;/p&gt;
  final pulumi.Input<String?>? anonymousAuthDisableDate,

  /// &lt;p&gt;True if a 30-day migration period is enabled, during which administrators can create role mappings. Only necessary when &lt;a href='https://docs.aws.amazon.com/opensearch-service/latest/developerguide/fgac.html#fgac-enabling-existing'&gt;enabling fine-grained access control on an existing domain&lt;/a&gt;.&lt;/p&gt;
  final pulumi.Input<bool?>? anonymousAuthEnabled,

  /// &lt;p&gt;True if fine-grained access control is enabled.&lt;/p&gt;
  final pulumi.Input<bool?>? enabled,

  /// &lt;p&gt;True if the internal user database is enabled.&lt;/p&gt;
  final pulumi.Input<bool?>? internalUserDatabaseEnabled,

  /// &lt;p&gt;Container for information about the SAML configuration for OpenSearch Dashboards.&lt;/p&gt;
  final pulumi.Input<SAMLOptionsOutputResponse?>? samlOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anonymousAuthDisableDate': ?anonymousAuthDisableDate,
      'anonymousAuthEnabled': ?anonymousAuthEnabled,
      'enabled': ?enabled,
      'internalUserDatabaseEnabled': ?internalUserDatabaseEnabled,
      'samlOptions':
          ?pulumi.Input.mapOptionalInputValue<
            SAMLOptionsOutputResponse,
            Map<String, dynamic>
          >(samlOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anonymousAuthDisableDate: pulumi.decodeOptionalInput(
        map['anonymousAuthDisableDate'],
        pulumi.decodeString,
      ),
      anonymousAuthEnabled: pulumi.decodeOptionalInput(
        map['anonymousAuthEnabled'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      internalUserDatabaseEnabled: pulumi.decodeOptionalInput(
        map['internalUserDatabaseEnabled'],
        pulumi.decodeBool,
      ),
      samlOptions: pulumi.decodeOptionalObjectInput(
        map['samlOptions'],
        SAMLOptionsOutputResponse.fromMap,
      ),
    );
  }
}

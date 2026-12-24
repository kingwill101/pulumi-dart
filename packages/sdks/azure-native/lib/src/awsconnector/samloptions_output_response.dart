// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'samlidp_response.dart';

/// Definition of SAMLOptionsOutput
class const SAMLOptionsOutputResponse({
  /// &lt;p&gt;True if SAML is enabled.&lt;/p&gt;
  final pulumi.Input<bool?>? enabled,

  /// &lt;p&gt;Describes the SAML identity provider's information.&lt;/p&gt;
  final pulumi.Input<SAMLIdpResponse?>? idp,

  /// &lt;p&gt;The key used for matching the SAML roles attribute.&lt;/p&gt;
  final pulumi.Input<String?>? rolesKey,

  /// &lt;p&gt;The duration, in minutes, after which a user session becomes inactive.&lt;/p&gt;
  final pulumi.Input<int?>? sessionTimeoutMinutes,

  /// &lt;p&gt;The key used for matching the SAML subject attribute.&lt;/p&gt;
  final pulumi.Input<String?>? subjectKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'idp':
          ?pulumi.Input.mapOptionalInputValue<
            SAMLIdpResponse,
            Map<String, dynamic>
          >(idp, (value) => value.toMap()),
      'rolesKey': ?rolesKey,
      'sessionTimeoutMinutes': ?sessionTimeoutMinutes,
      'subjectKey': ?subjectKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      idp: pulumi.decodeOptionalObjectInput(
        map['idp'],
        SAMLIdpResponse.fromMap,
      ),
      rolesKey: pulumi.decodeOptionalInput(
        map['rolesKey'],
        pulumi.decodeString,
      ),
      sessionTimeoutMinutes: pulumi.decodeOptionalInput(
        map['sessionTimeoutMinutes'],
        pulumi.decodeInt,
      ),
      subjectKey: pulumi.decodeOptionalInput(
        map['subjectKey'],
        pulumi.decodeString,
      ),
    );
  }
}

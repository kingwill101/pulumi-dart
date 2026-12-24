// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entra_authentication_response.dart';

/// Authentication related configuration for the SQL Server Instance.
class const AuthenticationResponse({
  /// Mode of authentication in SqlServer.
  final pulumi.Input<String?>? mode,

  /// Entra Authentication configuration for the SQL Server Instance.
  final pulumi.Input<List<EntraAuthenticationResponse>?>?
  sqlServerEntraIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'sqlServerEntraIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            List<EntraAuthenticationResponse>,
            List<Map<String, dynamic>>
          >(
            sqlServerEntraIdentity,
            (value) =>
                pulumi.Input.encodeList<
                  EntraAuthenticationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      sqlServerEntraIdentity: pulumi.decodeOptionalInput(
        map['sqlServerEntraIdentity'],
        (value) =>
            pulumi.decodeObjectList(value, EntraAuthenticationResponse.fromMap),
      ),
    );
  }
}

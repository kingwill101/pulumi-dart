// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entra_authentication.dart';

/// Authentication related configuration for the SQL Server Instance.
class const Authentication({
  /// Mode of authentication in SqlServer.
  final pulumi.Input<dynamic>? mode,

  /// Entra Authentication configuration for the SQL Server Instance.
  final pulumi.Input<List<EntraAuthentication>?>? sqlServerEntraIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'sqlServerEntraIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            List<EntraAuthentication>,
            List<Map<String, dynamic>>
          >(
            sqlServerEntraIdentity,
            (value) =>
                pulumi.Input.encodeList<
                  EntraAuthentication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], (value) => value),
      sqlServerEntraIdentity: pulumi.decodeOptionalInput(
        map['sqlServerEntraIdentity'],
        (value) => pulumi.decodeObjectList(value, EntraAuthentication.fromMap),
      ),
    );
  }
}

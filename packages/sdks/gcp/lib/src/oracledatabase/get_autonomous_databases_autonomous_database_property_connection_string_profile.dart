// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAutonomousDatabasesAutonomousDatabasePropertyConnectionStringProfile({
  /// The current consumer group being used by the connection.
  /// Possible values:
  /// CONSUMER_GROUP_UNSPECIFIED
  /// HIGH
  /// MEDIUM
  /// LOW
  /// TP
  /// TPURGENT
  required final pulumi.Input<String> consumerGroup,

  /// The display name for the database connection.
  required final pulumi.Input<String> displayName,

  /// The host name format being currently used in connection string.
  /// Possible values:
  /// HOST_FORMAT_UNSPECIFIED
  /// FQDN
  /// IP
  required final pulumi.Input<String> hostFormat,

  /// This field indicates if the connection string is regional and is only
  /// applicable for cross-region Data Guard.
  required final pulumi.Input<bool> isRegional,

  /// The protocol being used by the connection.
  /// Possible values:
  /// PROTOCOL_UNSPECIFIED
  /// TCP
  /// TCPS
  required final pulumi.Input<String> protocol,

  /// The current session mode of the connection.
  /// Possible values:
  /// SESSION_MODE_UNSPECIFIED
  /// DIRECT
  /// INDIRECT
  required final pulumi.Input<String> sessionMode,

  /// The syntax of the connection string.
  /// Possible values:
  /// SYNTAX_FORMAT_UNSPECIFIED
  /// LONG
  /// EZCONNECT
  /// EZCONNECTPLUS
  required final pulumi.Input<String> syntaxFormat,

  /// This field indicates the TLS authentication type of the connection.
  /// Possible values:
  /// TLS_AUTHENTICATION_UNSPECIFIED
  /// SERVER
  /// MUTUAL
  required final pulumi.Input<String> tlsAuthentication,

  /// The value of the connection string.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerGroup': consumerGroup,
      'displayName': displayName,
      'hostFormat': hostFormat,
      'isRegional': isRegional,
      'protocol': protocol,
      'sessionMode': sessionMode,
      'syntaxFormat': syntaxFormat,
      'tlsAuthentication': tlsAuthentication,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerGroup: pulumi.decodeInput(
        map['consumerGroup'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      hostFormat: pulumi.decodeInput(map['hostFormat'], pulumi.decodeString),
      isRegional: pulumi.decodeInput(map['isRegional'], pulumi.decodeBool),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      sessionMode: pulumi.decodeInput(map['sessionMode'], pulumi.decodeString),
      syntaxFormat: pulumi.decodeInput(
        map['syntaxFormat'],
        pulumi.decodeString,
      ),
      tlsAuthentication: pulumi.decodeInput(
        map['tlsAuthentication'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}

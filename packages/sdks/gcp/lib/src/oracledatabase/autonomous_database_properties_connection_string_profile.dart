// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutonomousDatabasePropertiesConnectionStringProfile({
  /// The current consumer group being used by the connection.
  /// Possible values:
  /// CONSUMER_GROUP_UNSPECIFIED
  /// HIGH
  /// MEDIUM
  /// LOW
  /// TP
  /// TPURGENT
  final pulumi.Input<String?>? consumerGroup,

  /// The display name for the Autonomous Database. The name does not have to
  /// be unique within your project.
  final pulumi.Input<String?>? displayName,

  /// The host name format being currently used in connection string.
  /// Possible values:
  /// HOST_FORMAT_UNSPECIFIED
  /// FQDN
  /// IP
  final pulumi.Input<String?>? hostFormat,

  /// This field indicates if the connection string is regional and is only
  /// applicable for cross-region Data Guard.
  final pulumi.Input<bool?>? isRegional,

  /// The protocol being used by the connection.
  /// Possible values:
  /// PROTOCOL_UNSPECIFIED
  /// TCP
  /// TCPS
  final pulumi.Input<String?>? protocol,

  /// The current session mode of the connection.
  /// Possible values:
  /// SESSION_MODE_UNSPECIFIED
  /// DIRECT
  /// INDIRECT
  final pulumi.Input<String?>? sessionMode,

  /// The syntax of the connection string.
  /// Possible values:
  /// SYNTAX_FORMAT_UNSPECIFIED
  /// LONG
  /// EZCONNECT
  /// EZCONNECTPLUS
  final pulumi.Input<String?>? syntaxFormat,

  /// This field indicates the TLS authentication type of the connection.
  /// Possible values:
  /// TLS_AUTHENTICATION_UNSPECIFIED
  /// SERVER
  /// MUTUAL
  final pulumi.Input<String?>? tlsAuthentication,

  /// The value of the connection string.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerGroup': ?consumerGroup,
      'displayName': ?displayName,
      'hostFormat': ?hostFormat,
      'isRegional': ?isRegional,
      'protocol': ?protocol,
      'sessionMode': ?sessionMode,
      'syntaxFormat': ?syntaxFormat,
      'tlsAuthentication': ?tlsAuthentication,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerGroup: pulumi.decodeOptionalInput(
        map['consumerGroup'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      hostFormat: pulumi.decodeOptionalInput(
        map['hostFormat'],
        pulumi.decodeString,
      ),
      isRegional: pulumi.decodeOptionalInput(
        map['isRegional'],
        pulumi.decodeBool,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      sessionMode: pulumi.decodeOptionalInput(
        map['sessionMode'],
        pulumi.decodeString,
      ),
      syntaxFormat: pulumi.decodeOptionalInput(
        map['syntaxFormat'],
        pulumi.decodeString,
      ),
      tlsAuthentication: pulumi.decodeOptionalInput(
        map['tlsAuthentication'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Connection profile for how users connect to lab virtual machines.
class ConnectionProfileResponse {
  /// The enabled access level for Client Access over RDP.
  final pulumi.Input<String?>? clientRdpAccess;

  /// The enabled access level for Client Access over SSH.
  final pulumi.Input<String?>? clientSshAccess;

  /// The enabled access level for Web Access over RDP.
  final pulumi.Input<String?>? webRdpAccess;

  /// The enabled access level for Web Access over SSH.
  final pulumi.Input<String?>? webSshAccess;

  /// Creates a new [ConnectionProfileResponse].
  /// [clientRdpAccess] The enabled access level for Client Access over RDP.
  /// [clientSshAccess] The enabled access level for Client Access over SSH.
  /// [webRdpAccess] The enabled access level for Web Access over RDP.
  /// [webSshAccess] The enabled access level for Web Access over SSH.
  new({
    pulumi.Input<String?>? clientRdpAccess,
    pulumi.Input<String?>? clientSshAccess,
    pulumi.Input<String?>? webRdpAccess,
    pulumi.Input<String?>? webSshAccess,
  }) : clientRdpAccess = clientRdpAccess ?? pulumi.Input.fromValue('None'),
       clientSshAccess = clientSshAccess ?? pulumi.Input.fromValue('None'),
       webRdpAccess = webRdpAccess ?? pulumi.Input.fromValue('None'),
       webSshAccess = webSshAccess ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientRdpAccess': ?clientRdpAccess,
      'clientSshAccess': ?clientSshAccess,
      'webRdpAccess': ?webRdpAccess,
      'webSshAccess': ?webSshAccess,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientRdpAccess: pulumi.decodeOptionalInput(
        map['clientRdpAccess'],
        pulumi.decodeString,
      ),
      clientSshAccess: pulumi.decodeOptionalInput(
        map['clientSshAccess'],
        pulumi.decodeString,
      ),
      webRdpAccess: pulumi.decodeOptionalInput(
        map['webRdpAccess'],
        pulumi.decodeString,
      ),
      webSshAccess: pulumi.decodeOptionalInput(
        map['webSshAccess'],
        pulumi.decodeString,
      ),
    );
  }
}

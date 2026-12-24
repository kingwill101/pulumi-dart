// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The specifications of the failover group resource.
class FailoverGroupSpecResponse {
  /// The name of the partner SQL managed instance.
  final pulumi.Input<String?>? partnerMI;

  /// The mirroring endpoint public certificate for the partner SQL managed instance. Only PEM format is supported.
  final pulumi.Input<String?>? partnerMirroringCert;

  /// The mirroring endpoint URL of the partner SQL managed instance.
  final pulumi.Input<String?>? partnerMirroringURL;

  /// The partner sync mode of the SQL managed instance.
  final pulumi.Input<String?>? partnerSyncMode;

  /// The role of the SQL managed instance in this failover group.
  final pulumi.Input<String> role;

  /// The shared name of the failover group for this SQL managed instance. Both SQL managed instance and its partner have to use the same shared name.
  final pulumi.Input<String?>? sharedName;

  /// The name of the SQL managed instance with this failover group role.
  final pulumi.Input<String?>? sourceMI;

  /// Creates a new [FailoverGroupSpecResponse].
  /// [partnerMI] The name of the partner SQL managed instance.
  /// [partnerMirroringCert] The mirroring endpoint public certificate for the partner SQL managed instance. Only PEM format is supported.
  /// [partnerMirroringURL] The mirroring endpoint URL of the partner SQL managed instance.
  /// [partnerSyncMode] The partner sync mode of the SQL managed instance.
  /// [role] The role of the SQL managed instance in this failover group.
  /// [sharedName] The shared name of the failover group for this SQL managed instance. Both SQL managed instance and its partner have to use the same shared name.
  /// [sourceMI] The name of the SQL managed instance with this failover group role.
  new({
    this.partnerMI,
    this.partnerMirroringCert,
    this.partnerMirroringURL,
    pulumi.Input<String?>? partnerSyncMode,
    pulumi.Input<String>? role,
    this.sharedName,
    this.sourceMI,
  }) : partnerSyncMode = partnerSyncMode ?? pulumi.Input.fromValue('async'),
       role = role ?? pulumi.Input.fromValue('primary');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'partnerMI': ?partnerMI,
      'partnerMirroringCert': ?partnerMirroringCert,
      'partnerMirroringURL': ?partnerMirroringURL,
      'partnerSyncMode': ?partnerSyncMode,
      'role': role,
      'sharedName': ?sharedName,
      'sourceMI': ?sourceMI,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partnerMI: pulumi.decodeOptionalInput(
        map['partnerMI'],
        pulumi.decodeString,
      ),
      partnerMirroringCert: pulumi.decodeOptionalInput(
        map['partnerMirroringCert'],
        pulumi.decodeString,
      ),
      partnerMirroringURL: pulumi.decodeOptionalInput(
        map['partnerMirroringURL'],
        pulumi.decodeString,
      ),
      partnerSyncMode: pulumi.decodeOptionalInput(
        map['partnerSyncMode'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      sharedName: pulumi.decodeOptionalInput(
        map['sharedName'],
        pulumi.decodeString,
      ),
      sourceMI: pulumi.decodeOptionalInput(
        map['sourceMI'],
        pulumi.decodeString,
      ),
    );
  }
}

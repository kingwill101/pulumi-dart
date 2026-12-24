// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAccount.
class const GetAccountResult({
  /// The total number of droplets current user or team may have active at one time.
  final int? dropletLimit,

  /// The email address used by the current user to register for DigitalOcean.
  final String? email,

  /// If true, the user has verified their account via email. False otherwise.
  final bool? emailVerified,

  /// The total number of floating IPs the current user or team may have.
  final int? floatingIpLimit,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// This value is one of "active", "warning" or "locked".
  final String? status,

  /// A human-readable message giving more details about the status of the account.
  final String? statusMessage,

  /// The unique universal identifier for the current user.
  final String? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropletLimit': ?dropletLimit,
      'email': ?email,
      'emailVerified': ?emailVerified,
      'floatingIpLimit': ?floatingIpLimit,
      'id': ?id,
      'status': ?status,
      'statusMessage': ?statusMessage,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropletLimit: pulumi.decodeOptional(
        map['dropletLimit'],
        pulumi.decodeInt,
      ),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      emailVerified: pulumi.decodeOptional(
        map['emailVerified'],
        pulumi.decodeBool,
      ),
      floatingIpLimit: pulumi.decodeOptional(
        map['floatingIpLimit'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
    );
  }
}

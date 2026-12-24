// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNfs.
class const GetNfsResult({
  /// The host IP of the NFS server accessible from the associated VPC.
  final String? host,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The mount path for accessing the NFS share.
  final String? mountPath,

  /// Name of the NFS share.
  final String? name,

  /// The performance tier of the NFS share (`standard` or `high`).
  final String? performanceTier,

  /// The region where the NFS share is located.
  final String? region,

  /// The size of the NFS share in GiB.
  final int? size,

  /// The current status of the NFS share.
  final String? status,
  final List<String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': ?host,
      'id': ?id,
      'mountPath': ?mountPath,
      'name': ?name,
      'performanceTier': ?performanceTier,
      'region': ?region,
      'size': ?size,
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      mountPath: pulumi.decodeOptional(map['mountPath'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      performanceTier: pulumi.decodeOptional(
        map['performanceTier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeInt),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

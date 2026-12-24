// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseInstancesInstancePointInTimeRestoreContext({
  /// The name of the allocated IP range for the internal IP Cloud SQL instance. For example: "google-managed-services-default". If you set this, then Cloud SQL creates the IP address for the cloned instance in the allocated range. This range must comply with [RFC 1035](https://tools.ietf.org/html/rfc1035) standards. Specifically, the name must be 1-63 characters long and match the regular expression a-z?.
  required final pulumi.Input<String> allocatedIpRange,

  /// The Google Cloud Backup and Disaster Recovery Datasource URI. For example: "projects/my-project/locations/us-central1/datasources/my-datasource".
  required final pulumi.Input<String> datasource,

  /// The date and time to which you want to restore the instance.
  required final pulumi.Input<String> pointInTime,

  /// Point-in-time recovery of an instance to the specified zone. If no zone is specified, then clone to the same primary zone as the source instance.
  required final pulumi.Input<String> preferredZone,

  /// To filter out the Cloud SQL instances which are located in the specified region.
  required final pulumi.Input<String> region,

  /// The name of the target instance to restore to.
  required final pulumi.Input<String> targetInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedIpRange': allocatedIpRange,
      'datasource': datasource,
      'pointInTime': pointInTime,
      'preferredZone': preferredZone,
      'region': region,
      'targetInstance': targetInstance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedIpRange: pulumi.decodeInput(
        map['allocatedIpRange'],
        pulumi.decodeString,
      ),
      datasource: pulumi.decodeInput(map['datasource'], pulumi.decodeString),
      pointInTime: pulumi.decodeInput(map['pointInTime'], pulumi.decodeString),
      preferredZone: pulumi.decodeInput(
        map['preferredZone'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      targetInstance: pulumi.decodeInput(
        map['targetInstance'],
        pulumi.decodeString,
      ),
    );
  }
}

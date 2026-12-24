// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dbsnapshot_attribute.dart';

/// Definition of awsRdsDBSnapshotAttributesResult
class const AwsRdsDBSnapshotAttributesResultProperties({
  /// &lt;p&gt;The list of attributes and values for the manual DB snapshot.&lt;/p&gt;
  final pulumi.Input<List<DBSnapshotAttribute>?>? dbSnapshotAttributes,

  /// &lt;p&gt;The identifier of the manual DB snapshot that the attributes apply to.&lt;/p&gt;
  final pulumi.Input<String?>? dbSnapshotIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbSnapshotAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<DBSnapshotAttribute>,
            List<Map<String, dynamic>>
          >(
            dbSnapshotAttributes,
            (value) =>
                pulumi.Input.encodeList<
                  DBSnapshotAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dbSnapshotIdentifier': ?dbSnapshotIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbSnapshotAttributes: pulumi.decodeOptionalInput(
        map['dbSnapshotAttributes'],
        (value) => pulumi.decodeObjectList(value, DBSnapshotAttribute.fromMap),
      ),
      dbSnapshotIdentifier: pulumi.decodeOptionalInput(
        map['dbSnapshotIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}

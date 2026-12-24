// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grant.dart';
import 'owner.dart';

/// Definition of awsS3AccessControlPolicy
class const AwsS3AccessControlPolicyProperties({
  /// &lt;p&gt;A list of grants.&lt;/p&gt;
  final pulumi.Input<List<Grant>?>? grants,

  /// &lt;p&gt;Container for the bucket owner's display name and ID.&lt;/p&gt;
  final pulumi.Input<Owner?>? owner,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grants':
          ?pulumi.Input.mapOptionalInputValue<
            List<Grant>,
            List<Map<String, dynamic>>
          >(
            grants,
            (value) => pulumi.Input.encodeList<Grant, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'owner': ?pulumi.Input.mapOptionalInputValue<Owner, Map<String, dynamic>>(
        owner,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grants: pulumi.decodeOptionalInput(
        map['grants'],
        (value) => pulumi.decodeObjectList(value, Grant.fromMap),
      ),
      owner: pulumi.decodeOptionalObjectInput(map['owner'], Owner.fromMap),
    );
  }
}

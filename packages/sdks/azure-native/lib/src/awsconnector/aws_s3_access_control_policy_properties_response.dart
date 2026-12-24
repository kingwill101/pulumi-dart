// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grant_response.dart';
import 'owner_response.dart';

/// Definition of awsS3AccessControlPolicy
class const AwsS3AccessControlPolicyPropertiesResponse({
  /// &lt;p&gt;A list of grants.&lt;/p&gt;
  final pulumi.Input<List<GrantResponse>?>? grants,

  /// &lt;p&gt;Container for the bucket owner's display name and ID.&lt;/p&gt;
  final pulumi.Input<OwnerResponse?>? owner,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grants':
          ?pulumi.Input.mapOptionalInputValue<
            List<GrantResponse>,
            List<Map<String, dynamic>>
          >(
            grants,
            (value) =>
                pulumi.Input.encodeList<GrantResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'owner':
          ?pulumi.Input.mapOptionalInputValue<
            OwnerResponse,
            Map<String, dynamic>
          >(owner, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grants: pulumi.decodeOptionalInput(
        map['grants'],
        (value) => pulumi.decodeObjectList(value, GrantResponse.fromMap),
      ),
      owner: pulumi.decodeOptionalObjectInput(
        map['owner'],
        OwnerResponse.fromMap,
      ),
    );
  }
}

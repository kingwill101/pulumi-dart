// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'criteria_response.dart';
import 'tag_response.dart';

/// Definition of awsMacieAllowList
class const AwsMacieAllowListPropertiesResponse({
  /// AllowList ARN.
  final pulumi.Input<String?>? arn,

  /// AllowList criteria. The regex or s3 object to use for the AllowList.
  final pulumi.Input<CriteriaResponse?>? criteria,

  /// Description of AllowList.
  final pulumi.Input<String?>? description,

  /// AllowList ID.
  final pulumi.Input<String?>? id,

  /// Name of AllowList.
  final pulumi.Input<String?>? name,

  /// AllowList status. The status for the AllowList
  final pulumi.Input<String?>? status,

  /// A collection of tags associated with a resource
  final pulumi.Input<List<TagResponse>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'criteria':
          ?pulumi.Input.mapOptionalInputValue<
            CriteriaResponse,
            Map<String, dynamic>
          >(criteria, (value) => value.toMap()),
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'status': ?status,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      criteria: pulumi.decodeOptionalObjectInput(
        map['criteria'],
        CriteriaResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_redshift_cluster_parameter_group_response.dart';
import 'tag_response.dart';

/// Definition of awsRedshiftClusterParameterGroup
class const AwsRedshiftClusterParameterGroupPropertiesResponse({
  /// A description of the parameter group.
  final pulumi.Input<String?>? description,

  /// The Amazon Redshift engine version to which the cluster parameter group applies. The cluster engine version determines the set of parameters.
  final pulumi.Input<String?>? parameterGroupFamily,

  /// The name of the cluster parameter group.
  final pulumi.Input<String?>? parameterGroupName,

  /// An array of parameters to be modified. A maximum of 20 parameters can be modified in a single request.
  final pulumi.Input<List<ParameterRedshiftClusterParameterGroupResponse>?>?
  parameters,

  /// An array of key-value pairs to apply to this resource.
  final pulumi.Input<List<TagResponse>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'parameterGroupFamily': ?parameterGroupFamily,
      'parameterGroupName': ?parameterGroupName,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ParameterRedshiftClusterParameterGroupResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ParameterRedshiftClusterParameterGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      parameterGroupFamily: pulumi.decodeOptionalInput(
        map['parameterGroupFamily'],
        pulumi.decodeString,
      ),
      parameterGroupName: pulumi.decodeOptionalInput(
        map['parameterGroupName'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ParameterRedshiftClusterParameterGroupResponse.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
    );
  }
}

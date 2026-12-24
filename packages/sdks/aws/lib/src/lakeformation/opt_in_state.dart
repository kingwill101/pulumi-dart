// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'opt_in_condition.dart';
import 'opt_in_principal.dart';
import 'opt_in_resource_data.dart';

/// Input properties used for looking up and filtering OptIn resources.
class const OptInState({
  /// Lake Formation condition, which applies to permissions and opt-ins that contain an expression. See `condition` Block for more details.
  final pulumi.Input<List<OptInCondition>?>? conditions,

  /// Last modified date and time of the record.
  final pulumi.Input<String?>? lastModified,

  /// User who updated the record.
  final pulumi.Input<String?>? lastUpdatedBy,

  /// Lake Formation principal. Supported principals are IAM users or IAM roles. See `principal` Block for more details.
  final pulumi.Input<List<OptInPrincipal>?>? principals,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Structure for the resource. See `resourceData` Block for more details.
  final pulumi.Input<List<OptInResourceData>?>? resourceDatas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<OptInCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<OptInCondition, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'lastModified': ?lastModified,
      'lastUpdatedBy': ?lastUpdatedBy,
      'principals':
          ?pulumi.Input.mapOptionalInputValue<
            List<OptInPrincipal>,
            List<Map<String, dynamic>>
          >(
            principals,
            (value) =>
                pulumi.Input.encodeList<OptInPrincipal, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'region': ?region,
      'resourceDatas':
          ?pulumi.Input.mapOptionalInputValue<
            List<OptInResourceData>,
            List<Map<String, dynamic>>
          >(
            resourceDatas,
            (value) =>
                pulumi.Input.encodeList<
                  OptInResourceData,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, OptInCondition.fromMap),
      ),
      lastModified: pulumi.decodeOptionalInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      lastUpdatedBy: pulumi.decodeOptionalInput(
        map['lastUpdatedBy'],
        pulumi.decodeString,
      ),
      principals: pulumi.decodeOptionalInput(
        map['principals'],
        (value) => pulumi.decodeObjectList(value, OptInPrincipal.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceDatas: pulumi.decodeOptionalInput(
        map['resourceDatas'],
        (value) => pulumi.decodeObjectList(value, OptInResourceData.fromMap),
      ),
    );
  }
}

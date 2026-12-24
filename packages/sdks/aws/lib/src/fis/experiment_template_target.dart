// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'experiment_template_target_filter.dart';
import 'experiment_template_target_resource_tag.dart';

class const ExperimentTemplateTarget({
  /// Filter(s) for the target. Filters can be used to select resources based on specific attributes returned by the respective describe action of the resource type. For more information, see [Targets for AWS FIS](https://docs.aws.amazon.com/fis/latest/userguide/targets.html#target-filters). See below.
  final pulumi.Input<List<ExperimentTemplateTargetFilter>?>? filters,

  /// Friendly name given to the target.
  required final pulumi.Input<String> name,

  /// Resource type parameters.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Set of ARNs of the resources to target with an action. Conflicts with `resourceTag`.
  final pulumi.Input<List<String>?>? resourceArns,

  /// Tag(s) the resources need to have to be considered a valid target for an action. Conflicts with `resourceArns`. See below.
  final pulumi.Input<List<ExperimentTemplateTargetResourceTag>?>? resourceTags,

  /// AWS resource type. The resource type must be supported for the specified action. To find out what resource types are supported, see [Targets for AWS FIS](https://docs.aws.amazon.com/fis/latest/userguide/targets.html#resource-types).
  required final pulumi.Input<String> resourceType,

  /// Scopes the identified resources. Valid values are `ALL` (all identified resources), `COUNT(n)` (randomly select `n` of the identified resources), `PERCENT(n)` (randomly select `n` percent of the identified resources).
  ///
  /// &gt; **NOTE:** The `target` configuration block requires either `resourceArns` or `resourceTag`.
  required final pulumi.Input<String> selectionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExperimentTemplateTargetFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  ExperimentTemplateTargetFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'parameters': ?parameters,
      'resourceArns': ?resourceArns,
      'resourceTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExperimentTemplateTargetResourceTag>,
            List<Map<String, dynamic>>
          >(
            resourceTags,
            (value) =>
                pulumi.Input.encodeList<
                  ExperimentTemplateTargetResourceTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceType': resourceType,
      'selectionMode': selectionMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          ExperimentTemplateTargetFilter.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceArns: pulumi.decodeOptionalInput(
        map['resourceArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceTags: pulumi.decodeOptionalInput(
        map['resourceTags'],
        (value) => pulumi.decodeObjectList(
          value,
          ExperimentTemplateTargetResourceTag.fromMap,
        ),
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      selectionMode: pulumi.decodeInput(
        map['selectionMode'],
        pulumi.decodeString,
      ),
    );
  }
}

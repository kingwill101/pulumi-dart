// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'software_update_configuration_target_azure_query_tag.dart';

class const SoftwareUpdateConfigurationTargetAzureQuery({
  /// Specifies a list of locations to scope the query to.
  final pulumi.Input<List<String>?>? locations,

  /// Specifies a list of Subscription or Resource Group ARM Ids to query.
  final pulumi.Input<List<String>?>? scopes,

  /// Specifies how the specified tags to filter VMs. Possible values are `Any` and `All`.
  final pulumi.Input<String?>? tagFilter,

  /// A mapping of tags used for query filter. One or more `tags` block as defined below.
  final pulumi.Input<List<SoftwareUpdateConfigurationTargetAzureQueryTag>?>?
  tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locations': ?locations,
      'scopes': ?scopes,
      'tagFilter': ?tagFilter,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<SoftwareUpdateConfigurationTargetAzureQueryTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  SoftwareUpdateConfigurationTargetAzureQueryTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagFilter: pulumi.decodeOptionalInput(
        map['tagFilter'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          SoftwareUpdateConfigurationTargetAzureQueryTag.fromMap,
        ),
      ),
    );
  }
}

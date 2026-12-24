// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'search_resource_property.dart';

class const SearchResource({
  /// ARN of resource.
  required final pulumi.Input<String> arn,

  /// The date and time that the information about this resource property was last updated.
  required final pulumi.Input<String> lastReportedAt,

  /// Amazon Web Services account that owns the resource.
  required final pulumi.Input<String> owningAccountId,

  /// Structure with additional type-specific details about the resource.  See `properties` below.
  required final pulumi.Input<List<SearchResourceProperty>> properties,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  required final pulumi.Input<String> region,

  /// Type of the resource.
  required final pulumi.Input<String> resourceType,

  /// Amazon Web Service that owns the resource and is responsible for creating and updating it.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'lastReportedAt': lastReportedAt,
      'owningAccountId': owningAccountId,
      'properties':
          pulumi.Input.mapInputValue<
            List<SearchResourceProperty>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  SearchResourceProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': region,
      'resourceType': resourceType,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      lastReportedAt: pulumi.decodeInput(
        map['lastReportedAt'],
        pulumi.decodeString,
      ),
      owningAccountId: pulumi.decodeInput(
        map['owningAccountId'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) =>
            pulumi.decodeObjectList(value, SearchResourceProperty.fromMap),
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}

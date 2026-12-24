// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multi_region_endpoint_details.dart';
import 'multi_region_endpoint_route.dart';
import 'multi_region_endpoint_timeouts.dart';

/// Input properties used for looking up and filtering MultiRegionEndpoint resources.
class const MultiRegionEndpointState({
  /// ARN of the multi-region endpoint.
  final pulumi.Input<String?>? arn,

  /// Configuration details for the endpoint. See `details` Block below.
  final pulumi.Input<MultiRegionEndpointDetails?>? details,

  /// ID assigned to the multi-region endpoint.
  final pulumi.Input<String?>? endpointId,

  /// Name of the multi-region endpoint.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? endpointName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of active routes. See `routes` Block below.
  final pulumi.Input<List<MultiRegionEndpointRoute>?>? routes,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<MultiRegionEndpointTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            MultiRegionEndpointDetails,
            Map<String, dynamic>
          >(details, (value) => value.toMap()),
      'endpointId': ?endpointId,
      'endpointName': ?endpointName,
      'region': ?region,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<MultiRegionEndpointRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  MultiRegionEndpointRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            MultiRegionEndpointTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      details: pulumi.decodeOptionalObjectInput(
        map['details'],
        MultiRegionEndpointDetails.fromMap,
      ),
      endpointId: pulumi.decodeOptionalInput(
        map['endpointId'],
        pulumi.decodeString,
      ),
      endpointName: pulumi.decodeOptionalInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) =>
            pulumi.decodeObjectList(value, MultiRegionEndpointRoute.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        MultiRegionEndpointTimeouts.fromMap,
      ),
    );
  }
}

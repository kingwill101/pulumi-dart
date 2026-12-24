// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'location_response.dart';

/// Output only. Derived details about the job posting.
class const JobDerivedInfoResponse({
  /// Job categories derived from Job.title and Job.description.
  required final pulumi.Input<List<String>> jobCategories,

  /// Structured locations of the job, resolved from Job.addresses. locations are exactly matched to Job.addresses in the same order.
  required final pulumi.Input<List<LocationResponse>> locations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobCategories': jobCategories,
      'locations':
          pulumi.Input.mapInputValue<
            List<LocationResponse>,
            List<Map<String, dynamic>>
          >(
            locations,
            (value) =>
                pulumi.Input.encodeList<LocationResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobCategories: pulumi.decodeInput(
        map['jobCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      locations: pulumi.decodeInput(
        map['locations'],
        (value) => pulumi.decodeObjectList(value, LocationResponse.fromMap),
      ),
    );
  }
}

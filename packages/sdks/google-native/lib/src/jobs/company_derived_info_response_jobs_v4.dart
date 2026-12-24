// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'location_response_jobs_v4.dart';

/// Derived details about the company.
class const CompanyDerivedInfoResponseJobsV4({
  /// A structured headquarters location of the company, resolved from Company.headquarters_address if provided.
  required final pulumi.Input<LocationResponseJobsV4> headquartersLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headquartersLocation':
          pulumi.Input.mapInputValue<
            LocationResponseJobsV4,
            Map<String, dynamic>
          >(headquartersLocation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headquartersLocation: pulumi.decodeObjectInput(
        map['headquartersLocation'],
        LocationResponseJobsV4.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'location_response.dart';

/// Derived details about the company.
class const CompanyDerivedInfoResponse({
  /// A structured headquarters location of the company, resolved from Company.hq_location if provided.
  required final pulumi.Input<LocationResponse> headquartersLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headquartersLocation':
          pulumi.Input.mapInputValue<LocationResponse, Map<String, dynamic>>(
            headquartersLocation,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headquartersLocation: pulumi.decodeObjectInput(
        map['headquartersLocation'],
        LocationResponse.fromMap,
      ),
    );
  }
}

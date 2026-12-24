// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// Product Feature
class const ProductFeatureResponse({
  /// The timestamp in UTC when the billing ends.
  required final pulumi.Input<String> billingEndDate,

  /// The timestamp in UTC when the billing starts.
  required final pulumi.Input<String> billingStartDate,

  /// The timestamp in UTC when the user disenrolled the feature.
  required final pulumi.Input<String> disenrollmentDate,

  /// The timestamp in UTC when the user enrolls the feature.
  required final pulumi.Input<String> enrollmentDate,

  /// The errors that were encountered during the feature enrollment or disenrollment.
  required final pulumi.Input<ErrorDetailResponse> error,

  /// Product feature name.
  final pulumi.Input<String?>? name,

  /// Indicates the current status of the product features.
  final pulumi.Input<String?>? subscriptionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingEndDate': billingEndDate,
      'billingStartDate': billingStartDate,
      'disenrollmentDate': disenrollmentDate,
      'enrollmentDate': enrollmentDate,
      'error':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'name': ?name,
      'subscriptionStatus': ?subscriptionStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingEndDate: pulumi.decodeInput(
        map['billingEndDate'],
        pulumi.decodeString,
      ),
      billingStartDate: pulumi.decodeInput(
        map['billingStartDate'],
        pulumi.decodeString,
      ),
      disenrollmentDate: pulumi.decodeInput(
        map['disenrollmentDate'],
        pulumi.decodeString,
      ),
      enrollmentDate: pulumi.decodeInput(
        map['enrollmentDate'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeObjectInput(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      subscriptionStatus: pulumi.decodeOptionalInput(
        map['subscriptionStatus'],
        pulumi.decodeString,
      ),
    );
  }
}

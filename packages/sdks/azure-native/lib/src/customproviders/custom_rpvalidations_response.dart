// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A validation to apply on custom resource provider requests.
class const CustomRPValidationsResponse({
  /// A link to the validation specification. The specification must be hosted on raw.githubusercontent.com.
  required final pulumi.Input<String> specification,

  /// The type of validation to run against a matching request.
  final pulumi.Input<String?>? validationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'specification': specification,
      'validationType': ?validationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      specification: pulumi.decodeInput(
        map['specification'],
        pulumi.decodeString,
      ),
      validationType: pulumi.decodeOptionalInput(
        map['validationType'],
        pulumi.decodeString,
      ),
    );
  }
}

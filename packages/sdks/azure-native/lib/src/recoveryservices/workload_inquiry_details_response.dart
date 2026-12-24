// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inquiry_validation_response.dart';

/// Details of an inquired protectable item.
class const WorkloadInquiryDetailsResponse({
  /// Inquiry validation such as permissions and other backup validations.
  final pulumi.Input<InquiryValidationResponse?>? inquiryValidation,

  /// Contains the protectable item Count inside this Container.
  final pulumi.Input<double?>? itemCount,

  /// Type of the Workload such as SQL, Oracle etc.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inquiryValidation':
          ?pulumi.Input.mapOptionalInputValue<
            InquiryValidationResponse,
            Map<String, dynamic>
          >(inquiryValidation, (value) => value.toMap()),
      'itemCount': ?itemCount,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inquiryValidation: pulumi.decodeOptionalObjectInput(
        map['inquiryValidation'],
        InquiryValidationResponse.fromMap,
      ),
      itemCount: pulumi.decodeOptionalInput(
        map['itemCount'],
        pulumi.decodeNumber,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}

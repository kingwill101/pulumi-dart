// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inquiry_validation.dart';

/// Details of an inquired protectable item.
class const WorkloadInquiryDetails({
  /// Inquiry validation such as permissions and other backup validations.
  final pulumi.Input<InquiryValidation?>? inquiryValidation,

  /// Contains the protectable item Count inside this Container.
  final pulumi.Input<double?>? itemCount,

  /// Type of the Workload such as SQL, Oracle etc.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inquiryValidation':
          ?pulumi.Input.mapOptionalInputValue<
            InquiryValidation,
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
        InquiryValidation.fromMap,
      ),
      itemCount: pulumi.decodeOptionalInput(
        map['itemCount'],
        pulumi.decodeNumber,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}

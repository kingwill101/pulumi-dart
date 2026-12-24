// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_group.dart';

/// Details of the Program EduEnrollment.
class const EduEnrollmentProperties({
  /// The domain groups associated with this enrollment.
  required final pulumi.Input<List<DomainGroup>> domains,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domains':
          pulumi.Input.mapInputValue<
            List<DomainGroup>,
            List<Map<String, dynamic>>
          >(
            domains,
            (value) =>
                pulumi.Input.encodeList<DomainGroup, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domains: pulumi.decodeInput(
        map['domains'],
        (value) => pulumi.decodeObjectList(value, DomainGroup.fromMap),
      ),
    );
  }
}

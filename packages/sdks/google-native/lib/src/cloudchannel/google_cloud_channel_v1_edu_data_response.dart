// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Required Edu Attributes
class const GoogleCloudChannelV1EduDataResponse({
  /// Size of the institute.
  required final pulumi.Input<String> instituteSize,

  /// Designated institute type of customer.
  required final pulumi.Input<String> instituteType,

  /// Web address for the edu customer's institution.
  required final pulumi.Input<String> website,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instituteSize': instituteSize,
      'instituteType': instituteType,
      'website': website,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instituteSize: pulumi.decodeInput(
        map['instituteSize'],
        pulumi.decodeString,
      ),
      instituteType: pulumi.decodeInput(
        map['instituteType'],
        pulumi.decodeString,
      ),
      website: pulumi.decodeInput(map['website'], pulumi.decodeString),
    );
  }
}
